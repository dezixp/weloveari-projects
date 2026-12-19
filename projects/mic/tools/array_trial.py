"""Offline six-cardioid trial. Requires NumPy and a mono 16 kHz PCM16 speech WAV."""
import argparse
import math
from pathlib import Path
import wave

import numpy as np

from holds import HOLDS, MOUTH, SPEAKERS, grip_axis, pickup, unit

RATE = 16000
BLOCK = 1600
RADIUS = 0.012
UP = (0, 0, 1)
CASES = [
    ("Lips", HOLDS[0][1], HOLDS[0][2]),
    ("Chin up", HOLDS[1][1], UP),
    ("Chin 18", HOLDS[1][1], grip_axis(18, 0)),
    ("Chin ahead", HOLDS[1][1], (1, 0, 0)),
    ("Chin sideways", HOLDS[1][1], (0, 1, 0)),
    ("Chest up", HOLDS[2][1], UP),
    ("Chest ahead", HOLDS[2][1], (1, 0, 0)),
    ("Chest down", *HOLDS[4][1:]),
    ("Arm aimed", HOLDS[5][1], unit(np.subtract(MOUTH, HOLDS[5][1]))),
]


def power(x):
    return np.mean(x*x, axis=-1)


def normalized(x):
    return x / np.sqrt(power(x))


def read_voice(path):
    with wave.open(str(path), "rb") as w:
        if w.getparams()[:3] != (1, 2, RATE):
            raise ValueError("Expected mono 16 kHz PCM16")
        x = np.frombuffer(w.readframes(w.getnframes()), "<i2").astype(float)
    if len(x) < RATE or not power(x):
        raise ValueError("Need at least one second of non-silent speech")
    return normalized(np.pad(x, (0, -len(x) % BLOCK)))


def beat(n, seed=18):
    rng = np.random.default_rng(seed)
    t = np.arange(n)/RATE
    q = t % 0.5
    kick = np.sin(2*np.pi*(53*q + 2*(1-np.exp(-42*q))))*np.exp(-10*q)
    snare = rng.normal(size=n)*np.exp(-22*q)
    snare *= (t % 1 >= 0.5)
    hat = np.diff(rng.normal(size=n), prepend=0)*np.exp(-65*(t % 0.25))
    bass = np.array([98, 123.47, 146.83, 110])[np.floor(t*2).astype(int) % 4]
    return normalized(kick + 0.55*snare + 0.22*hat + 0.35*np.sin(2*np.pi*bass*q)*np.exp(-5*q))


def axes(forward, roll):
    z = np.array(unit(forward))
    base = [0, 1, 0] if abs(z[1]) < 0.99 else [0, 0, 1]
    x = np.array(unit(np.cross(base, z)))
    a = math.radians(roll)
    x = x*math.cos(a) + np.cross(z, x)*math.sin(a)
    y = np.cross(z, x)
    return np.array([z, -z, x, -x, y, -y])


def propagate(x, source, center, directions):
    # The specified position is the front diaphragm. Offset other faces inward.
    origin = center - RADIUS*directions[0]
    samples = np.arange(len(x))
    channels = []
    for axis in directions:
        mic = origin + RADIUS*axis
        delay = math.dist(mic, source)*RATE/343
        channels.append(pickup("cardioid", mic, axis, source) *
                        np.interp(samples-delay, samples, x, left=0))
    return np.array(channels)


def scene(voice, music, center, forward, roll, extra=None):
    directions = axes(forward, roll)
    speech = propagate(voice, MOUTH, center, directions)
    backing = sum(propagate(music, s, center, directions) for s in SPEAKERS)
    if extra is not None:
        backing += propagate(extra, (0.15, 0.55, 1.5), center, directions)
    return speech, backing


def reference_basis(music):
    # Fit a causal 0..6 ms acoustic path independently in each observation block.
    taps = 97
    delayed = np.lib.stride_tricks.sliding_window_view(np.pad(music, (taps-1, 0)), taps)
    for start in range(0, len(music), BLOCK):
        q, r = np.linalg.qr(delayed[start:start+BLOCK])
        yield q[:, np.abs(np.diag(r)) > 1e-9]


def select(mix, calibration, basis):
    """Only the mixed channels, initial beat-only power and optional dry feed enter here."""
    weights = np.zeros((3, 6, mix.shape[1]))
    chosen = np.zeros(3, dtype=int)
    ramp = np.minimum(1, np.arange(BLOCK)/(0.015*RATE))
    for i, q in enumerate(basis):
        window = slice(i*BLOCK, (i+1)*BLOCK)
        block = mix[:, window]
        p = power(block)
        correlated = np.sum((block @ q)**2, axis=1)/BLOCK
        scores = np.array([p, p/(calibration+1e-10), p/(correlated+1e-10)])
        best = scores.argmax(axis=1)
        for k, row in enumerate(scores):
            old = chosen[k]
            # A near-zero projected beat can give huge ratios even for a bad
            # reference. Hold the current face without evidence of a matching feed.
            aligned = np.max(correlated/(p+1e-10)) > 0.70
            if (k != 2 or aligned) and row[best[k]] > 1.26*row[old]:
                chosen[k] = best[k]
            weights[k, old, window] = 1-ramp
            weights[k, chosen[k], window] += ramp
    # Play the previous decision while measuring the next block, with no lookahead.
    playback = np.zeros_like(weights)
    playback[:, 0, :BLOCK] = 1
    playback[:, :, BLOCK:] = weights[:, :, :-BLOCK]
    return playback


def evaluate(speech, noise, calibration, basis):
    weights = select(speech+noise, calibration, basis)
    # Isolated tracks are used only for scoring and an unattainable best fixed channel.
    best = np.argmax(power(speech)/power(noise))
    def outputs(x):
        return np.vstack([x[0], np.einsum("kct,ct->kt", weights, x), x[best]])
    v, b = outputs(speech), outputs(noise)
    ratios = 10*np.log10(power(v)/power(b))
    return ratios, (v+b)/np.sqrt(power(v))[:, None]


def save_demo(folder, audio):
    folder.mkdir(parents=True, exist_ok=True)
    scale = 30000/np.max(np.abs(audio))
    for label, track in zip(("front", "loudest", "calibrated", "feed", "best"), audio):
        with wave.open(str(folder/(label+".wav")), "wb") as w:
            w.setparams((1, 2, RATE, 0, "NONE", ""))
            w.writeframes((track*scale).astype("<i2").tobytes())


def trial(voice, demo=None, rival_voice=None):
    # Each speaker has +6 dB source RMS relative to the talker at equal range.
    music = 2*beat(len(voice))
    calibration_beat = 2*beat(RATE, seed=42)
    basis = list(reference_basis(music))
    print("Voice/interference dB. Front absolute, others change vs front. Higher is better.")
    print("Scenario        Front Loudest  Calib   Feed   Best")
    for name, center, forward in CASES:
        rows = []
        for roll in range(0, 90, 15):
            v, b = scene(voice, music, center, forward, roll)
            cal = scene(voice[:RATE], calibration_beat, center, forward, roll)[1]
            result, audio = evaluate(v, b, power(cal), basis)
            rows.append(result)
            if demo and roll == 0 and name == "Chest ahead":
                save_demo(demo, audio)
        report(name, rows)
    for name, level, rival, lag in [("Turn 90", 1, False, 0), ("Louder beat", 2, False, 0),
                                    ("Second voice", 1, True, 0), ("20ms late", 1, False, 320),
                                    ("400ms late", 1, False, 6400)]:
        reference = list(reference_basis(np.pad(music[:-lag], (lag, 0)))) if lag else basis
        rows = []
        center = HOLDS[2][1]
        for roll in range(0, 90, 15):
            cal = scene(voice[:RATE], calibration_beat, center, UP, roll)[1]
            extra = None
            if rival:
                extra = (np.resize(rival_voice, voice.size) if rival_voice is not None
                         else np.roll(voice, RATE//3))
            v, b = scene(voice, music*level, center, (1, 0, 0), roll, extra)
            result, audio = evaluate(v, b, power(cal), reference)
            rows.append(result)
            if demo and roll == 0 and name == "Turn 90":
                save_demo(demo/"turn", audio)
        report(name, rows)


def report(name, rows):
    scores = np.array(rows)
    scores[:, 1:] -= scores[:, :1]
    print(f"{name:14}", " ".join(f"{x:+6.1f}" for x in np.median(scores, axis=0)),
          f"  feed range {scores[:,3].min():+.1f}..{scores[:,3].max():+.1f}")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("speech", type=Path)
    parser.add_argument("--demo", type=Path)
    parser.add_argument("--rival", type=Path, help="Second mono speech WAV for competing voice")
    args = parser.parse_args()
    trial(read_voice(args.speech), args.demo, read_voice(args.rival) if args.rival else None)

"""How each way of holding the guests' mic changes the voice and the beat it picks up.

A rough model, not a measurement: free field (outdoors, no walls), point sources, the level falling 6 dB per doubling
of distance, and textbook polar patterns with a floor (real mics never reject anything completely). Everything is
compared with holding the mic right, at the lips. Change the numbers below to match a real setup.

Run: python3 holds.py
"""

import math

# Side view in metres: x points from the guest toward Ari's rig, z is height. The guest stands 0.8 m from the rig.
MOUTH = (0.0, 0.0, 1.55)
SPEAKERS = [(0.8, -0.25, 0.6), (0.8, 0.25, 0.6)]  # round speakers hanging low on the front of the rig
FLOOR = 10 ** (-24 / 20)  # the deepest rejection we trust: -24 dB

PATTERNS = {
    "cardioid": lambda c: 0.5 + 0.5 * c,
    "supercardioid": lambda c: 0.37 + 0.63 * c,
    "omni": lambda c: 1.0,
}


def sub(a, b):
    return tuple(x - y for x, y in zip(a, b))


def norm(v):
    return math.sqrt(sum(x * x for x in v))


def unit(v):
    n = norm(v)
    return tuple(x / n for x in v)


def pickup(pattern, mic, axis, source):
    """Level at the mic from a source, as a linear factor: polar pattern times 1/distance."""
    to = sub(source, mic)
    cos = sum(a * b for a, b in zip(unit(axis), unit(to)))
    return max(abs(PATTERNS[pattern](cos)), FLOOR) / norm(to)


def toward(point, mic):
    return sub(point, mic)


def hold(name, mic, axis):
    return name, mic, axis


CHEST = (0.10, 0.0, 1.25)
HOLDS = [
    hold("at the lips, pointed at the mouth", (0.03, 0.0, 1.55), (-1, 0, 0)),
    hold("below the chin, pointed up at the mouth", (0.05, 0.0, 1.45), None),
    hold("at the chest, pointed up at the mouth", CHEST, None),
    hold("at the chest, pointed straight ahead", CHEST, (1, 0, 0)),
    hold("at the chest, tipped 30 degrees down", CHEST, (math.cos(math.radians(30)), 0, -math.sin(math.radians(30)))),
    hold("arm's length, pointed at the mouth", (0.45, 0.0, 1.35), None),
]


def db(x):
    return 20 * math.log10(x)


def levels(pattern, mic, axis):
    axis = axis or toward(MOUTH, mic)
    voice = pickup(pattern, mic, axis, MOUTH)
    beat = sum(pickup(pattern, mic, axis, s) for s in SPEAKERS)
    return db(voice), db(beat)


def vertical_holds():
    """Keep the acoustic center fixed and let gravity set the axis."""
    for name, mic, axis in HOLDS:
        if axis is None:
            yield hold(name.split(",")[0] + ", straight up", mic, (0, 0, 1))


def grip_axis(pitch, turn):
    """Vertical handle, tipped capsule. Zero turn faces the guest, 180 faces the rig."""
    p, t = map(math.radians, (pitch, turn))
    return -math.sin(p) * math.cos(t), math.sin(p) * math.sin(t), math.cos(p)


def grip_table():
    """Compare identical capsule positions to the gravity head, including handed-off backwards."""
    print("\nFixed grips versus straight up, same capsule position (dB).")
    print("Positive voice is louder. Negative matched beat is better.")
    print(f"{'hold':18} {'pitch':>5} {'turn':>5} " +
          " ".join(f"{p + ' voice/beat':>25}" for p in PATTERNS))
    for name, mic, up in vertical_holds():
        for pitch in (18, 27):
            for turn in (0, 45, 90, 180):
                cells = []
                for pattern in PATTERNS:
                    v0, b0 = levels(pattern, mic, up)
                    v, b = levels(pattern, mic, grip_axis(pitch, turn))
                    cells.append(f"{v-v0:+.1f} / {b-b0-(v-v0):+.1f}")
                print(f"{name.split(',')[0]:18} {pitch:5} {turn:5} " +
                      " ".join(f"{cell:>25}" for cell in cells))


def table():
    """For each hold: how far the voice drops, and how much more beat the mic sends once the voice is turned back up
    to where it was. The reference for both is a cardioid mic held at the lips. More beat means the guest sits lower
    in the mix, and the closer the speaker gets to ringing."""
    v0, b0 = levels("cardioid", HOLDS[0][1], HOLDS[0][2])
    print("Compared with a cardioid mic held at the lips (dB). Voice: how much quieter the voice is.")
    print("The other columns: how much more beat the mic picks up once the voice is turned back up.\n")
    print(f"{'hold':44} {'voice':>6} " + " ".join(f"{p:>14}" for p in PATTERNS))
    for name, mic, axis in [*HOLDS, *vertical_holds()]:
        cells = []
        for pattern in PATTERNS:
            v, b = levels(pattern, mic, axis)
            cells.append((b - b0) - (v - v0))
        v, _ = levels("cardioid", mic, axis)
        print(f"{name:44} {v - v0:6.1f} " + " ".join(f"{c:14.1f}" for c in cells))


if __name__ == "__main__":
    table()
    grip_table()

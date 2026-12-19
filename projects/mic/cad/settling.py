"""Score one release from CSV with columns time_s,error_deg. Time starts at release."""

import csv
import math
import sys


def score(samples, dwell=0.5, band=5):
    """Last excursion controls settling. Require an observed tail, no extrapolation."""
    samples = list(samples)
    if not samples or samples[0][0] != 0 or dwell <= 0 or band <= 0:
        raise ValueError("Start at release (0 s), use positive dwell and band")
    last_out = -1
    for i, (t, angle) in enumerate(samples):
        if not math.isfinite(t) or not math.isfinite(angle):
            raise ValueError("Nonfinite observation")
        if i and not 0 < t-samples[i-1][0] <= dwell/5 + 1e-9:
            raise ValueError("Need increasing timestamps and at least five intervals per dwell")
        if abs(angle) > band:
            last_out = i
    end = samples[-1][0]
    if end < dwell:
        raise ValueError("Recording shorter than the observation window")
    tail = [angle for t, angle in samples if t >= end-dwell]
    entry = samples[last_out+1][0] if last_out+1 < len(samples) else None
    if entry is not None and end-entry < dwell-1e-9:
        entry = None
    return entry, sum(tail)/len(tail), max(tail)-min(tail)


if __name__ == "__main__":
    for filename in sys.argv[1:]:
        with open(filename, newline="") as stream:
            result = score((float(r["time_s"]), float(r["error_deg"]))
                           for r in csv.DictReader(stream))
        entry, mean, span = result
        status = "unconfirmed" if entry is None else f"{entry:.3f} s"
        print(f"{filename}  settled: {status}  last 0.5 s mean {mean:+.2f}°, range {span:.2f}°")

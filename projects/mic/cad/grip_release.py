"""Screen the 18 fixed-handle releases for one unchanged level-grip setup."""

import csv
from itertools import product
import sys

from settling import score


FIELDS = ("handle_deg", "start_deg", "trial", "time_s", "pitch_deg")


def analyze(rows):
    runs = {key: [] for key in product((-30, 0, 30), (-20, 20), (1, 2, 3))}
    for line, row in enumerate(rows, 2):
        if row.keys() != set(FIELDS) or None in row.values():
            raise ValueError(f"Record {line}: expected five complete fields")
        key = tuple(int(str(row[k])) for k in FIELDS[:3])
        if key not in runs:
            raise ValueError(f"Unexpected release {key}")
        pitch = float(row["pitch_deg"])
        if not -180 <= pitch <= 180:
            raise ValueError(f"Record {line}: expected signed atan2 pitch in degrees")
        runs[key].append((float(row["time_s"]), pitch))

    results = {}
    for key, samples in runs.items():
        if not samples or samples[0][1] != key[1]:
            raise ValueError(f"{key}: missing run or incorrect observed start")
        if samples[-1][0] < 3 or any(b[0]-a[0] > 0.1+1e-9 for a, b in zip(samples, samples[1:])):
            raise ValueError(f"{key}: need three seconds and gaps no larger than 0.1 s")
        results[key] = score(samples, dwell=2, band=5)
    return results


def screen(rows):
    return {key: result[0] for key, result in analyze(rows).items()}


def main(filename):
    with open(filename, newline="", encoding="utf-8-sig") as stream:
        rows = csv.DictReader(stream, strict=True)
        if sorted(rows.fieldnames or []) != sorted(FIELDS):
            raise ValueError("Use each column exactly once: " + ",".join(FIELDS))
        results = analyze(rows)
    failed = False
    for key, (entry, mean, span) in results.items():
        late = entry is None or entry > 1
        failed |= late
        print(key, "FAIL" if late else "in band", entry,
              f"last 2 s mean {mean:+.2f} deg, range {span:.2f} deg")
    if failed:
        print("FAIL: late or unconfirmed settling")
    else:
        worst = max(results, key=lambda key: results[key][0])
        print("18 traces in band. Latest entry (s)", results[worst][0], "at", worst)
        print("Timing only. Review video and independent arrest separately.")
    return int(failed)


if __name__ == "__main__":
    if len(sys.argv) != 2:
        sys.exit("Usage: python3 grip_release.py releases.csv (one setup per invocation)")
    try:
        sys.exit(main(sys.argv[1]))
    except (csv.Error, ValueError, KeyError, IndexError, OSError) as error:
        sys.exit(f"Cannot score release CSV: {error}")

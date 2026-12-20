"""Screen one weighted dummy retention record. Physical observation is required."""

import csv
import math
import sys

LIMITS = {
    "secured_mass_g": (425, 435),
    "inversion_shift_mm": (0, 2),
    "nose_down_s": (60, math.inf),
    "inversions": (10, math.inf),
    "max_migration_mm": (0, 1),
    "left_slack_mm": (1, 2),
    "right_slack_mm": (1, 2),
    "peak_travel_mm": (0, 3),
}
CHECKS = {
    "no_rattle", "no_rotation", "clamps_eased", "free_slide_before_tension",
    "backup_slack", "catch_alone_held_full_load", "knot_unchanged",
    "both_ports_intact", "both_ears_intact", "cord_intact", "cap_secure",
    "no_other_damage", "clamps_marks_slack_restored",
}


def screen(stream):
    rows = csv.reader(stream, strict=True)
    if next(rows, None) != ["observation", "value"]:
        raise ValueError("Expected observation,value")
    missing = CHECKS.union(LIMITS)
    failures = []
    for name, raw in rows:
        if name not in missing:
            raise ValueError(f"Unknown or duplicate observation: {name}")
        missing.remove(name)
        if name in CHECKS:
            ok = raw == "yes"
        else:
            low, high = LIMITS[name]
            try:
                value = float(raw)
            except ValueError:
                value = math.nan
            ok = math.isfinite(value) and low <= value <= high
            if name == "inversions":
                ok = ok and value.is_integer()
            if name == "peak_travel_mm":
                ok = ok and value > 0  # free slide and slack take-up must be observable
        if not ok:
            failures.append(name)
    return failures + sorted(missing)


if __name__ == "__main__":
    if len(sys.argv) != 2:
        sys.exit("Usage: python3 grip_arrest.py record.csv")
    try:
        with open(sys.argv[1], newline="", encoding="utf-8-sig") as stream:
            failures = screen(stream)
    except (csv.Error, ValueError, OSError) as error:
        sys.exit(f"Cannot read arrest record: {error}")
    if failures:
        sys.exit("STOP. Failed or unverified: " + ", ".join(failures))
    print("Recorded limits met. Verify the catch alone carried the load on video.")

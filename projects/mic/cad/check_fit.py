"""Check the point-up head fits together at sampled tilts, before printing anything.

For each direction the handle can lean (every 30 degrees around) it tilts the handle further and further, and asks
OpenSCAD whether any two parts end up in the same place (point-up-head.scad, part "collisions"). It reports how far
each direction goes before overlap, and fails on any overlap through the head's max_tilt.

Run:  python3 check_fit.py              (the SM58-size capsule)
      python3 check_fit.py small        (the small capsule)
      python3 check_fit.py sm58 gap=1   (any other setting from the .scad file, to try changes)

Needs OpenSCAD with the Manifold backend: set OPENSCAD to its path if it isn't found.
"""

import math
import os
import re
import shutil
import subprocess
import sys
import tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
MODEL = os.path.join(HERE, "point-up-head.scad")
AROUND = range(0, 360, 30)
STEP = 5


def openscad():
    for path in (os.environ.get("OPENSCAD"), shutil.which("openscad"), "/Applications/OpenSCAD.app/Contents/MacOS/OpenSCAD"):
        if path and os.path.exists(path):
            return path
    sys.exit("OpenSCAD not found: install it from openscad.org, or set OPENSCAD to its path.")


def handle_angles(lean, around):
    """The handle_tilt_x and handle_tilt_y that lean the handle `lean` degrees toward direction `around`."""
    s, c = math.sin(math.radians(lean)), math.cos(math.radians(lean))
    tilt_x = -math.degrees(math.asin(s * math.sin(math.radians(around))))
    tilt_y = math.degrees(math.atan2(s * math.cos(math.radians(around)), c))
    return tilt_x, tilt_y


def check(tool, settings, part, out, lean=0, around=0):
    tilt_x, tilt_y = handle_angles(lean, around)
    args = [tool, "--backend=manifold", "--hardwarnings", "-o", out]
    for setting in [*settings, f'part="{part}"', f"handle_tilt_x={tilt_x:.6f}", f"handle_tilt_y={tilt_y:.6f}"]:
        args += ["-D", setting]
    result = subprocess.run(args + [MODEL], capture_output=True, text=True)
    log = result.stdout + result.stderr
    # Beyond the design cone the fixed-length loop can run out before a solid hits.
    if 'ERROR: Assertion' in log and '"Free lead cannot span this tilt"' in log:
        return True, log
    # An empty intersection is OpenSCAD's expected error here. Surface all other failures.
    empty = "Current top level object is empty."
    if any(line.startswith(("ERROR:", "WARNING:")) and empty not in line for line in log.splitlines()):
        sys.exit(log)
    if result.returncode == 1 and empty in log:
        return False, log
    if result.returncode != 0 or not os.path.isfile(out):
        sys.exit(log or "OpenSCAD failed to render the fit check.")
    return True, log


def main():
    preset = sys.argv[1] if len(sys.argv) > 1 and "=" not in sys.argv[1] else "sm58"
    settings = [f'preset="{preset}"'] + [a for a in sys.argv[1:] if "=" in a]
    tool = openscad()
    with tempfile.TemporaryDirectory() as tmp:
        out = os.path.join(tmp, "check.stl")
        blocked, log = check(tool, settings, "seat_check", out)
        if blocked:
            sys.exit("Does NOT fit: the cradle blocks the capsule or sleeve.")
        if preset == "small" and check(tool, settings, "mount_check", out)[0]:
            sys.exit("Does NOT fit: ballast, rivet, retainer or magnet overlaps its mount.")
        if preset == "small" and check(tool, settings, "port_check", out)[0]:
            sys.exit("Does NOT fit: rear port band or air outlet blocked.")
        match = re.search(r"^ECHO: max_tilt = ([0-9.]+)$", log, re.MULTILINE)
        if not match:
            sys.exit("Missing tilt target from OpenSCAD.\n" + log)
        target = float(match.group(1))
        angles = sorted(set(range(0, 91, STEP)) | {target})
        print(f"Capsule: {preset}. Seat clear. Checking through {target:g} degrees.")
        first_hit = None
        for around in AROUND:
            limit = None
            for lean in angles:
                if check(tool, settings, "collisions", out, lean, around)[0]:
                    first_hit = lean if first_hit is None else min(first_hit, lean)
                    break
                limit = lean
            if limit is None:
                sys.exit("Does NOT fit: overlap or insufficient wire upright.")
            print(f"  toward {around:3d} degrees: clear to {limit:g} degrees")
    if first_hit is not None and first_hit <= target:
        sys.exit(f"Does NOT fit: overlap or insufficient wire at {first_hit:g} degrees within the {target:g} degree target.")
    print(f"Fits at all sampled angles through {target:g} degrees.")


if __name__ == "__main__":
    main()

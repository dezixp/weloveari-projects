"""Check the point-up head fits together at every tilt, before printing anything.

For each direction the handle can lean (every 30 degrees around) it tilts the handle further and further, and asks
OpenSCAD whether any two parts end up in the same place (point-up-head.scad, part "collisions"). It reports how far
each direction goes before something touches, and fails if that's less than the head's max_tilt.

Run:  python3 check_fit.py              (the SM58-size capsule)
      python3 check_fit.py small        (the small capsule)
      python3 check_fit.py sm58 gap=1   (any other setting from the .scad file, to try changes)

Needs OpenSCAD: set OPENSCAD to its path if it isn't found.
"""

import math
import os
import shutil
import subprocess
import sys
import tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
MODEL = os.path.join(HERE, "point-up-head.scad")
MAX_TILT = 60  # keep in step with max_tilt in the .scad file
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


def touches(tool, settings, lean, around, out):
    tilt_x, tilt_y = handle_angles(lean, around)
    args = [tool, "--backend=manifold", "-o", out, "-D", 'part="collisions"',
            "-D", f"handle_tilt_x={tilt_x:.3f}", "-D", f"handle_tilt_y={tilt_y:.3f}"]
    for setting in settings:
        args += ["-D", setting]
    result = subprocess.run(args + [MODEL], capture_output=True, text=True)
    text = result.stdout + result.stderr
    if "top level object is empty" in text:
        return False
    if "Parser error" in text or "Assertion" in text:
        sys.exit(text)
    return True


def main():
    preset = sys.argv[1] if len(sys.argv) > 1 and "=" not in sys.argv[1] else "sm58"
    settings = [f'preset="{preset}"'] + [a for a in sys.argv[1:] if "=" in a]
    tool = openscad()
    worst = 90
    with tempfile.TemporaryDirectory() as tmp:
        out = os.path.join(tmp, "check.stl")
        print(f"Capsule: {preset}. Leaning the handle in each direction until two parts touch:")
        for around in AROUND:
            lean = 0
            while lean <= 90 and not touches(tool, settings, lean, around, out):
                lean += STEP
            limit = lean - STEP
            worst = min(worst, limit)
            print(f"  toward {around:3d} degrees: clear to {limit} degrees" + ("" if limit < 90 else " or more"))
    if worst >= MAX_TILT:
        print(f"Fits: nothing touches up to {worst} degrees in any direction (the head needs {MAX_TILT}).")
    else:
        print(f"Does NOT fit: parts touch at {worst + STEP} degrees, short of the {MAX_TILT} the head needs.")
        sys.exit(1)


if __name__ == "__main__":
    main()

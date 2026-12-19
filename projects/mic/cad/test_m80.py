"""Checks for m80-retrofit.scad. Run with python3 -m unittest -v in cad/. Requires Manifold OpenSCAD.

The handle profile is estimated from a photograph, so these only show the parts are consistent with
that estimate: nothing here says they fit a real microphone.
"""

import ast
from pathlib import Path
import re
import struct
import subprocess
import tempfile
import unittest

import check_fit

MODEL = str(Path(__file__).with_name("m80-retrofit.scad"))
EMPTY = "Current top level object is empty."
TPU = 1.21  # g/cm3


def volume(path):
    """Volume in cm3 of a binary STL."""
    data = Path(path).read_bytes()
    (count,) = struct.unpack_from("<I", data, 80)
    total = 0.0
    for i in range(count):
        ax, ay, az, bx, by, bz, cx, cy, cz = struct.unpack_from("<9f", data, 84 + 50 * i + 12)
        total += ax * (by * cz - bz * cy) - ay * (bx * cz - bz * cx) + az * (bx * cy - by * cx)
    return abs(total) / 6 / 1000


class Retrofit(unittest.TestCase):
    def setUp(self):
        directory = tempfile.TemporaryDirectory()
        self.addCleanup(directory.cleanup)
        self.out = str(Path(directory.name) / "out.stl")
        self.tool = check_fit.openscad()

    def run_part(self, part, *settings):
        args = [self.tool, "--backend=manifold", "--export-format", "binstl", "-o", self.out, "-D", f'part="{part}"']
        for setting in settings:
            args += ["-D", setting]
        result = subprocess.run(args + [MODEL], capture_output=True, text=True)
        return result.returncode, result.stdout + result.stderr

    def solid(self, part, *settings):
        code, log = self.run_part(part, *settings)
        if code and EMPTY in log:
            return False
        self.assertEqual(code, 0, log)
        return True

    def report(self):
        code, log = self.run_part("report")
        return {name: ast.literal_eval(value) for name, value in re.findall(r"ECHO: (\w+) = (\[.*\])", log)}

    def test_clear_of_grille_cable_end_and_badge(self):
        self.assertFalse(self.solid("clearance"))
        self.assertFalse(self.solid("collar_clearance"))

    def test_planted_faults(self):
        self.assertTrue(self.solid("clearance", "base=30"))
        code, log = self.run_part("collar", "collar_z=95")
        self.assertIn("Collar would sit on the badge", log)
        code, log = self.run_part("collar", "collar_rise=8")
        self.assertIn("Collar is wider than the head", log)
        code, log = self.run_part("collar", "collar_z=112", "collar_rise=0")
        self.assertIn("Collar could reach the grille", log)

    def test_weights(self):
        self.assertTrue(self.solid("sleeve"))
        self.assertLess(volume(self.out) * TPU, 30)
        self.assertTrue(self.solid("collar"))
        self.assertLess(volume(self.out) * TPU, 10)

    def test_gauges_stop_on_round_handle(self):
        report = self.report()
        stops = [z for bore, z in report["gauge_stops"]]
        self.assertLess(stops[0], 83 - 8)
        for z in stops[1:]:
            self.assertGreater(z, 98)
            self.assertLess(z, 128 - 5)
        self.assertEqual(stops, sorted(stops))
        self.assertTrue(self.solid("gauges"))
        self.assertTrue(self.solid("rings"))


class LevelGrip(unittest.TestCase):
    """m80-level-grip.scad: the handle must swing clear of the mic and cradle."""

    MODEL = str(Path(__file__).with_name("m80-level-grip.scad"))

    def setUp(self):
        directory = tempfile.TemporaryDirectory()
        self.addCleanup(directory.cleanup)
        self.out = str(Path(directory.name) / "out.stl")
        self.tool = check_fit.openscad()

    def run_part(self, part, *settings):
        args = [self.tool, "--backend=manifold", "--export-format", "binstl", "-o", self.out, "-D", f'part="{part}"']
        for setting in settings:
            args += ["-D", setting]
        result = subprocess.run(args + [self.MODEL], capture_output=True, text=True)
        return result.returncode, result.stdout + result.stderr

    def solid(self, part, *settings):
        code, log = self.run_part(part, *settings)
        if code and EMPTY in log:
            return False
        self.assertEqual(code, 0, log)
        return True

    def test_swings_clear(self):
        for pivot in (73, 90, 99):
            for tilt in (-40, -20, 0, 20, 40):
                with self.subTest(pivot=pivot, tilt=tilt):
                    self.assertFalse(self.solid("collisions", f"pivot_at={pivot}", f"tilt={tilt}"))

    def test_saddle_slides_clear(self):
        for pivot in (73, 86, 99):
            with self.subTest(pivot=pivot):
                self.assertFalse(self.solid("saddle_check", f"pivot_at={pivot}"))

    def test_planted_faults(self):
        self.assertTrue(self.solid("collisions", "tilt=-55"))
        self.assertTrue(self.solid("collisions", "drop=60", "tilt=-30"))
        self.assertTrue(self.solid("saddle_check", "slide_fit=-0.3"))
        code, log = self.run_part("saddle", "pivot_at=110")
        self.assertIn("The saddle can't reach that far along the rail", log)

    def test_parts_render(self):
        for part in ("cradle", "saddle", "fork", "grip"):
            with self.subTest(part=part):
                self.assertTrue(self.solid(part))


if __name__ == "__main__":
    unittest.main()

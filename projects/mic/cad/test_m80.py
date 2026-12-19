"""Checks for m80-retrofit.scad and m80-level-grip.scad. Run with python3 -m unittest -v in cad/. Requires Manifold OpenSCAD.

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
import plate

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


class Plate(unittest.TestCase):
    """plate.py: the print files for the level grip. Nothing here has been sliced or printed."""

    @classmethod
    def setUpClass(cls):
        cls.directory = tempfile.TemporaryDirectory()
        cls.addClassCleanup(cls.directory.cleanup)
        for part in list(plate.LAYOUT) + list(plate.DUMMY):
            plate.export(part, cls.directory.name)

    def test_parts_sit_on_the_bed_and_fit(self):
        offsets, boxes = plate.placed(self.directory.name)
        spans = {}
        for part, (low, high) in boxes.items():
            self.assertAlmostEqual(low[2], 0, places=3, msg=part)
            self.assertLess(high[2], plate.BED, part)
            spans[part] = [(low[i] + offsets[part][i], high[i] + offsets[part][i]) for i in range(2)]
            for near, far in spans[part]:
                self.assertGreater(near, 5, part)
                self.assertLess(far, plate.BED - 5, part)
        parts = list(spans)
        for i, one in enumerate(parts):
            for other in parts[i + 1:]:
                apart = max(max(a[0] - b[1], b[0] - a[1]) for a, b in zip(spans[one], spans[other]))
                self.assertGreaterEqual(apart, plate.GAP - 0.01, f"{one} and {other}")

    def test_only_the_cradle_needs_supports(self):
        for part in list(plate.LAYOUT) + list(plate.DUMMY):
            area = plate.flat_ceiling(plate.stl_path(part, self.directory.name))
            if part == "cradle":
                self.assertGreater(area, 300)
            else:
                self.assertLess(area, 1, part)

    def test_saved_files_match_the_model(self):
        for saved, layout in ((plate.PLATE, plate.LAYOUT), (plate.DUMMY_PLATE, plate.DUMMY)):
            with self.subTest(plate=saved.name):
                total = 0
                for part in layout:
                    fresh = volume(plate.stl_path(part, self.directory.name))
                    self.assertAlmostEqual(volume(plate.stl_path(part)), fresh, places=3, msg=f"{part}: run plate.py again")
                    total += fresh
                # Read the 3MF back with OpenSCAD, which did not write it.
                reader = Path(self.directory.name) / "read.scad"
                reader.write_text(f'import("{saved.as_posix()}");')
                back = Path(self.directory.name) / "read.stl"
                args = [check_fit.openscad(), "--backend=manifold", "--export-format", "binstl", "-o", str(back), str(reader)]
                result = subprocess.run(args, capture_output=True, text=True)
                self.assertEqual(result.returncode, 0, result.stderr)
                self.assertAlmostEqual(volume(back), total, places=2)
                low, high = plate.box(back)
                self.assertGreater(min(low[:2]), 5)
                self.assertLess(max(high[:2]), plate.BED - 5)

    def test_stand_in_weighs_and_balances_like_a_mic_could(self):
        """Filled with nickels it reaches the M80's published weight and balances where the saddle can reach."""
        report = Path(self.directory.name) / "report.echo"
        subprocess.run([check_fit.openscad(), "-o", str(report), "-D", 'part="report"', LevelGrip.MODEL],
                       check=True, capture_output=True)
        log = report.read_text()
        seat, fit = (float(x) for x in re.search(r"coin_seat = ([\d.]+), coins_that_fit = (\d+)", log).groups())
        low, high = ast.literal_eval(re.search(r"slide = (\[.*?\])", log).group(1))
        pla = 1.24
        shell = volume(plate.stl_path("dummy", self.directory.name)) * pla
        cap = volume(plate.stl_path("dummy_cap", self.directory.name)) * pla
        at = 184 - plate.centre_of_weight(plate.stl_path("dummy", self.directory.name))[2]
        coins = 75
        self.assertLessEqual(coins, fit)
        total = shell + cap + coins * 5
        self.assertAlmostEqual(total, 430, delta=5)
        balance = (shell * at + cap * 187 + coins * 5 * (seat + coins * 1.95 / 2)) / total
        self.assertGreater(balance, low + 3)
        self.assertLess(balance, high - 3)


if __name__ == "__main__":
    unittest.main()

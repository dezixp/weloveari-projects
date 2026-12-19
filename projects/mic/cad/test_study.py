"""Run with python3 -m unittest -v in cad/. Requires Manifold OpenSCAD."""

import ast
import math
from pathlib import Path
import subprocess
import tempfile
import unittest
from unittest.mock import patch

import check_fit
from settling import score
from study import bend, field_index, geometry, pivot_data


class Geometry(unittest.TestCase):
    def setUp(self):
        directory = tempfile.TemporaryDirectory()
        self.addCleanup(directory.cleanup)
        self.out = Path(directory.name) / "check.stl"
        self.tool = check_fit.openscad()

    def solid(self, part, *settings):
        return check_fit.check(self.tool, ['preset="small"', *settings], part, str(self.out))[0]

    def test_grips(self):
        with patch.object(check_fit, "MODEL", str(Path(__file__).with_name("directional-grip.scad"))):
            for pitch in (18, 27):
                for cue in ("rib", "flat"):
                    with self.subTest(pitch=pitch, cue=cue):
                        args = [f"pitch={pitch}", f'cue="{cue}"']
                        self.assertFalse(self.solid("seat_check", *args))
                        self.assertFalse(self.solid("port_check", *args))
                        self.assertTrue(self.solid("port_check", *args, "vent_width=2"))

    def test_planted_faults(self):
        self.assertFalse(self.solid("port_check"))
        self.assertTrue(self.solid("port_check", "plenum_depth=0.5"))
        self.assertFalse(self.solid("mount_check"))
        self.assertTrue(self.solid("mount_check", "bond=-0.2"))
        self.assertTrue(self.solid("collisions", "loop_len=3"))

    def test_pivot_clearance(self):
        self.assertFalse(self.solid("pivot_check"))
        self.assertTrue(self.solid("pivot_check", "x_free=3"))
        self.assertTrue(self.solid("pivot_check", "y_free=3"))
        self.assertTrue(self.solid("pivot_check", "x_free=65"))

        # A reachable but excessive arch must actually cross the grille.
        hit, log = check_fit.check(self.tool, ['preset="small"', 'y_free=38'],
                                   "pivot_check", str(self.out))
        self.assertTrue(hit)
        self.assertNotIn("Assertion", log)

    def test_cone_return(self):
        # Cross upright, circle the rim, then reverse. Check every control point
        # in ring coordinates, including both sides of the azimuth wrap.
        poses = [check_fit.handle_angles(a, 0) for a in range(-60, 61)]
        poses += [check_fit.handle_angles(60, a) for a in range(361)]
        harness = self.out.with_suffix(".scad")
        report = self.out.with_suffix(".echo")
        harness.write_text(f"include <{check_fit.MODEL}>\n"
                           f"for (p={list(map(list, poses + poses[::-1]))}) "
                           "echo(path=spans(cradle_angle(p[0],p[1]),ring_angle(p[0],p[1])));")
        subprocess.run([self.tool, "--hardwarnings", "-D", 'preset="small"', "-D",
                        'part="trace_test"', "-o", report, harness], check=True)
        paths = [ast.literal_eval(line.split(" = ")[1]) for line in report.read_text().splitlines()
                 if line.startswith("ECHO: path =")]
        self.assertEqual(len(paths), 2*len(poses))
        self.assertEqual(paths, paths[::-1])
        self.assertEqual(paths[120], paths[len(poses)-1])
        # Equal azimuth steps do not give equal joint steps. Normalize by
        # actual joint travel using the guide chords on the 6 and 10 mm radii.
        for old, new in zip(paths, paths[1:]):
            self.assertEqual(old[1:3], new[1:3])
            for k, end, radius in ((0, 0, 6), (3, -1, 10)):
                chord = math.dist(old[k][end], new[k][end])
                travel = math.degrees(2*math.asin(chord/(2*radius)))
                self.assertLess(travel, 4)
                self.assertLess(max(map(math.dist, old[k], new[k])), 0.6*travel + 0.002)

    def test_capture(self):
        # Force relative motion past clearance. Each stop must produce a solid intersection.
        harness = self.out.with_suffix(".scad")
        source = f"include <{check_fit.MODEL}>\n"
        cases = [
            ("magnet()", "retainer()", "[0,0,-0.3]"),
            ("magnet()", "cradle()", "[0,0,0.3]"),
            ("magnet()", "retainer()", "[0.3,0,0]"),
            ("ballast()", "retainer()", "[0,0,-0.3]"),
            ("retainer()", "rivet()", "[0,0,-0.3]"),
            ("rivet()", "cradle()", "[0,0,-0.3]"),
            ("rivet()", "retainer()", "[0.3,0,0]"),
            ("rivet()", "retainer()", "[-0.3,0,0]"),
        ]
        with patch.object(check_fit, "MODEL", str(harness)):
            for moving, fixed, shift in cases:
                with self.subTest(moving=moving, fixed=fixed, shift=shift):
                    harness.write_text(source + f"intersection() {{ translate({shift}) {moving}; {fixed}; }}")
                    self.assertTrue(self.solid("capture_test"))


class Sensitivity(unittest.TestCase):
    def test_curve_resolution(self):
        head, curves = geometry()
        self.assertEqual([angle for angle, _ in curves], list(range(61)))
        upright = curves[0][1]
        for coarse, fine in zip(bend(upright), bend(upright, 1600)):
            self.assertAlmostEqual(coarse, fine, places=3)
        self.assertLess(bend(upright)[1], head[0]/2)

    def test_pivot_paths(self):
        free, paths = pivot_data()
        self.assertEqual(sorted(paths), list(range(-60, 61)))
        self.assertEqual(free, [22, 24])
        for angle, curves in paths.items():
            self.assertEqual(curves[1:3], paths[0][1:3])
            for left, right in zip(curves, curves[1:]):
                self.assertEqual(left[-1], right[0])
                # Both one-sided tangents must point along the same ray.
                def unit(a, b):
                    v = [y-x for x, y in zip(a, b)]
                    return [x/math.hypot(*v) for x in v]
                self.assertLess(math.dist(unit(*left[-2:]), unit(*right[:2])), 1e-6)
            for curve, target in zip((curves[0], curves[3]), free):
                length, radius, _ = bend([curve], 200)
                self.assertAlmostEqual(length, target, delta=0.004)
                self.assertGreater(radius, 1.8)
            if angle > -60:
                for old, new in zip(paths[angle-1], curves):
                    self.assertLess(max(map(math.dist, old, new)), 0.6)
        self.assertGreater(bend(paths[0][1:3])[1], 2)
        for curve in paths[0]:
            self.assertAlmostEqual(bend([curve])[1], bend([curve], 1600)[1], delta=0.001)

    def test_release(self):
        samples = [(i/20, 30 if i == 0 else -6 if i == 8 else 2) for i in range(21)]
        self.assertEqual(score(samples), (0.45, 2, 0))
        self.assertIsNone(score(samples[:-2])[0])
        self.assertIsNone(score([(t, 6) for t, _ in samples])[0])
        for bad in (samples[::-1], samples[::4], samples + [(1.05, math.nan)]):
            with self.assertRaises(ValueError):
                score(bad)

    def test_field_resolution(self):
        def ratio(n):
            return field_index(4, 4, 2, 3, n=n) / field_index(8, 4, 2, 3, n=n)
        self.assertAlmostEqual(ratio(24), ratio(48), delta=0.005)
        self.assertAlmostEqual(ratio(24), 3.42, delta=0.01)


if __name__ == "__main__":
    unittest.main()

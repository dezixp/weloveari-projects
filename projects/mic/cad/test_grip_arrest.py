"""Synthetic records only. Keep the published arrest worksheet blank."""

from io import StringIO
from pathlib import Path
import unittest

from grip_arrest import CHECKS, LIMITS, screen


class Arrest(unittest.TestCase):
    def setUp(self):
        self.record = dict.fromkeys(CHECKS, "yes")
        self.record.update(secured_mass_g=425, inversion_shift_mm=2, nose_down_s=60,
                           inversions=10, max_migration_mm=1, left_slack_mm=1,
                           right_slack_mm=2, peak_travel_mm=3)

    def read(self, record, extra=""):
        return screen(StringIO("observation,value\n" + "".join(
            f"{key},{value}\n" for key, value in record.items()) + extra))

    def test_blank_template(self):
        template = Path(__file__).with_name("grip_arrest.csv").read_text()
        self.assertEqual(set(template.splitlines()[1:]), {k + "," for k in self.record})
        self.assertCountEqual(screen(StringIO(template)), self.record)

    def test_boundaries_and_missing_observations(self):
        self.assertEqual(self.read(self.record), [])
        self.assertEqual(self.read(dict(self.record, secured_mass_g=435)), [])
        for name in self.record:
            record = self.record.copy()
            del record[name]
            self.assertEqual(self.read(record), [name])
            with self.assertRaises(ValueError):
                self.read(self.record, f"{name},yes\n")

    def test_false_arrest_or_damage(self):
        for name in CHECKS:
            for bad in ("no", "", "unknown"):
                self.assertEqual(self.read({**self.record, name: bad}), [name])

    def test_wrong_load_excess_travel_or_invalid_measurement(self):
        faults = dict(secured_mass_g=[424.9, 435.1], inversion_shift_mm=[2.01],
                      nose_down_s=[59.9], inversions=[9, 10.5], max_migration_mm=[1.01],
                      left_slack_mm=[0.99, 2.01], right_slack_mm=[0.99, 2.01],
                      peak_travel_mm=[0, 3.01])
        for name in LIMITS:
            for bad in faults[name] + [-1, "", "nan", "inf"]:
                with self.subTest(name=name, bad=bad):
                    self.assertEqual(self.read({**self.record, name: bad}), [name])

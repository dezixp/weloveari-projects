"""Synthetic observations only. Plant failures in the last of 18 releases."""

from contextlib import redirect_stdout
import csv
from io import StringIO
import subprocess
import sys
from pathlib import Path
import tempfile
from itertools import product
import unittest

from grip_release import main, screen


class Releases(unittest.TestCase):
    def setUp(self):
        self.rows = [
            dict(handle_deg=h, start_deg=s, trial=n, time_s=i/10,
                 pitch_deg=s if i < 10 else s/4)
            for h, s, n, i in product((-30, 0, 30), (-20, 20), (1, 2, 3), range(31))
        ]

    def test_full_set_at_limits(self):
        self.assertEqual(list(screen(self.rows).values()), [1]*18)

    def test_late_frozen_or_rebound(self):
        for index in (10, 29, 30):
            with self.subTest(index=index):
                rows = self.rows.copy()
                rows[index-31] = dict(rows[index-31], pitch_deg=-5.01)
                self.assertIsNone(screen(rows)[30, 20, 3])
        for row in self.rows[-31:]:
            row["pitch_deg"] = 20
        self.assertIsNone(screen(self.rows)[30, 20, 3])

    def test_invalid_evidence(self):
        for rows in (self.rows[:-31], self.rows[:-1], self.rows[:-5]+self.rows[-4:],
                     self.rows+self.rows[-31:], self.rows[:-1]+[dict(self.rows[-1], pitch_deg="nan")]):
            with self.assertRaises(ValueError):
                screen(rows)
        for pitch in (0, -20, 19):
            self.rows[-31]["pitch_deg"] = pitch
            with self.assertRaises(ValueError):
                screen(self.rows)

    def test_bad_clock_or_label(self):
        for index, change in [
            (-31, dict(time_s=0.01)), (-20, dict(time_s=1)),
            (-20, dict(time_s=0.99)), (-20, dict(time_s="inf")),
            (-20, dict(time_s=1.1001)), (-20, dict(trial=3.1)),
            (-20, dict(handle_deg=29)), (-20, dict(start_deg=19)),
        ]:
            with self.subTest(change=change), self.assertRaises(ValueError):
                rows = self.rows.copy()
                rows[index] = dict(rows[index], **change)
                screen(rows)

    def test_csv_rejects_ambiguous_evidence(self):
        fields = list(self.rows[0])
        for header, extra in [(fields + ["pitch_deg"], []), (fields, ["20"]),
                              (fields, None), (fields + ["setup"], ["left"])]:
            with self.subTest(header=header, extra=extra), self.assertRaises(ValueError):
                self.run_csv(header, extra)

    def run_csv(self, header, extra):
        with tempfile.NamedTemporaryFile(mode="w", newline="") as stream:
            writer = csv.writer(stream)
            writer.writerow(header)
            for row in self.rows:
                values = list(row.values())
                writer.writerow(values[:-1] if extra is None else values + extra)
            stream.flush()
            with redirect_stdout(StringIO()) as output:
                status = main(stream.name)
            return status, output.getvalue()

    def test_late_reentry_after_three_seconds_fails_cli(self):
        fields = list(self.rows[0])
        status, output = self.run_csv(fields, [])
        self.assertEqual(status, 0)
        self.assertIn("Latest entry (s) 1.0", output)
        last = self.rows[-1]
        self.rows.extend(dict(last, time_s=i/10, pitch_deg=5.01 if i == 31 else 0)
                         for i in range(31, 53))
        self.assertEqual(screen(self.rows)[30, 20, 3], 3.2)
        status, output = self.run_csv(fields, [])
        self.assertEqual(status, 1)
        self.assertIn("(30, 20, 3) FAIL 3.2", output)

    def test_impossible_early_pitch_cannot_settle(self):
        for pitch in (-360, 181, "inf"):
            rows = self.rows.copy()
            rows[-29] = dict(rows[-29], pitch_deg=pitch)
            with self.assertRaisesRegex(ValueError, "signed atan2"):
                screen(rows)

    def test_bias_and_rebound_range_are_visible(self):
        self.rows[-1]["pitch_deg"] = -5
        status, output = self.run_csv(list(self.rows[0]), [])
        self.assertEqual(status, 0)
        self.assertIn("last 2 s mean +4.52 deg, range 10.00 deg", output)
        self.assertIn("last 2 s mean -5.00 deg, range 0.00 deg", output)

    def test_cli_does_not_silently_ignore_another_setup(self):
        command = Path(__file__).with_name("grip_release.py")
        result = subprocess.run([sys.executable, command, "bare.csv", "left.csv"],
                                text=True, capture_output=True)
        self.assertNotEqual(result.returncode, 0)
        self.assertIn("one setup", result.stderr)

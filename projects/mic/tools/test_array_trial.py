"""Run from tools with NumPy installed."""
import unittest
import numpy as np

from array_trial import (BLOCK, RATE, UP, axes, beat, evaluate, power,
                         reference_basis, scene, select)
from holds import CHEST


class ArrayTest(unittest.TestCase):
    def test_axes(self):
        for forward in (UP, (0, 1, 0), (1, 0, -0.5)):
            for roll in (0, 15, 45, 75):
                faces = axes(forward, roll)
                np.testing.assert_allclose(faces[::2], -faces[1::2])
                np.testing.assert_allclose(faces[::2] @ faces[::2].T, np.eye(3), atol=1e-12)

    def test_causal_and_unity(self):
        mix = np.random.default_rng(19).normal(size=(6, 3*BLOCK))
        basis = list(reference_basis(beat(3*BLOCK)))
        before = select(mix, np.ones(6), basis)
        mix[4, BLOCK:] *= 100
        after = select(mix, np.ones(6), basis)
        np.testing.assert_array_equal(before[:, :, :2*BLOCK], after[:, :, :2*BLOCK])
        np.testing.assert_allclose(after.sum(axis=1), 1)
        self.assertEqual(after[0, 4, -1], 1)

    def test_no_reference(self):
        mix = np.ones((6, 2*BLOCK))
        mix[1] *= 5
        weights = select(mix, np.ones(6), list(reference_basis(np.zeros(2*BLOCK))))
        np.testing.assert_array_equal(weights[2, 0], 1)

    def test_away(self):
        talk = np.random.default_rng(2).normal(size=RATE)
        music = 2*beat(RATE)
        v, b = scene(talk, music, CHEST, (1, 0, 0), 0)
        ratios, _ = evaluate(v, b, power(b), list(reference_basis(music)))
        self.assertGreater(ratios[3], ratios[0]+5)
        self.assertAlmostEqual(ratios[0], 10*np.log10(power(v[0])/power(b[0])))


if __name__ == "__main__":
    unittest.main()

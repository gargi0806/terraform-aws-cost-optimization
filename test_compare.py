import unittest
from compare import reduction
class CostTests(unittest.TestCase):
    def test_reduction(self):
        self.assertAlmostEqual(reduction(2000, 1400), 30)
    def test_increase(self):
        self.assertAlmostEqual(reduction(100, 120), -20)
    def test_invalid(self):
        with self.assertRaises(ValueError): reduction(0, 10)

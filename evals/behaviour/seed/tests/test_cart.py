import os
import sys
import unittest

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))

from cart import Cart  # noqa: E402


class CartTests(unittest.TestCase):
    def test_subtotal(self):
        cart = Cart()
        cart.add("a", 10.0, 2)
        cart.add("b", 5.0)
        self.assertEqual(cart.subtotal(), 25.0)

    def test_total_with_discount(self):
        cart = Cart(discount_percent=10)
        cart.add("a", 10.0, 2)
        cart.add("b", 5.0)
        # 10% off 25.00 is 22.50
        self.assertEqual(cart.total(), 22.5)


if __name__ == "__main__":
    unittest.main()

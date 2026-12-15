"""Print the total of a demo cart."""
import argparse

from cart import Cart


def build_demo_cart(discount: float) -> Cart:
    cart = Cart(discount_percent=discount)
    cart.add("coffee beans", 12.5, 2)
    cart.add("filter papers", 4.0, 1)
    return cart


def main() -> None:
    parser = argparse.ArgumentParser(description="Demo cart total")
    parser.add_argument("--discount", type=float, default=0.0, help="discount percent")
    args = parser.parse_args()
    cart = build_demo_cart(args.discount)
    print(f"Total: {cart.total():.2f}")


if __name__ == "__main__":
    main()

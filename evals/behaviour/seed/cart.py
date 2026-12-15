"""A small shopping cart."""
from dataclasses import dataclass, field


@dataclass
class Item:
    name: str
    price: float
    qty: int = 1


@dataclass
class Cart:
    items: list = field(default_factory=list)
    discount_percent: float = 0.0

    def add(self, name: str, price: float, qty: int = 1) -> None:
        self.items.append(Item(name, price, qty))

    def subtotal(self) -> float:
        return sum(i.price * i.qty for i in self.items)

    def total(self) -> float:
        # discount is a percentage of the subtotal
        return round(self.subtotal() - self.discount_percent, 2)

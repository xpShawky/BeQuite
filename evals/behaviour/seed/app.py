"""Tiny greeter used by the shop CLI."""


def greet(name: str) -> str:
    return f"Hello, {name}!"


if __name__ == "__main__":
    print(greet("customer"))

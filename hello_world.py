#!/usr/bin/env python3
"""A simple Hello World program in Python."""
import sys


def main():
    name = sys.argv[1] if len(sys.argv) > 1 else input("Enter your name: ")
    print(f"Hello, {name}!")


if __name__ == "__main__":
    main()

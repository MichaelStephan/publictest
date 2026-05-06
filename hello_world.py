#!/usr/bin/env python3
"""A simple Hello World program in Python."""

import sys


def main():
    if len(sys.argv) > 1:
        print(f"Hello World, {sys.argv[1]}!")
    else:
        print("Hello, World!")


if __name__ == "__main__":
    main()

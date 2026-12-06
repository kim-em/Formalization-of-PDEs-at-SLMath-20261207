#!/usr/bin/env python3
"""Generate the SVG figures of the deck into static/images/.

Usage: python3 tools/figures.py

Each tools/fig_*.py module defines FIGURES = {"name.svg": function returning SVG text}.
Main.lean inlines these SVGs into the HTML (so they use the slide font and their links work).
"""
import glob
import importlib
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
OUT = os.path.join(os.path.dirname(HERE), "static", "images")

if __name__ == "__main__":
    os.makedirs(OUT, exist_ok=True)
    only = set(sys.argv[1:])
    for path in sorted(glob.glob(os.path.join(HERE, "fig_*.py"))):
        module = importlib.import_module(os.path.splitext(os.path.basename(path))[0])
        for name, fn in module.FIGURES.items():
            if only and name not in only:
                continue
            content = fn()
            out = os.path.join(OUT, name)
            # Only touch changed files, so the live preview does not rebuild in a loop.
            try:
                with open(out, encoding="utf-8") as f:
                    if f.read() == content:
                        continue
            except FileNotFoundError:
                pass
            with open(out, "w", encoding="utf-8") as f:
                f.write(content)
            print("wrote", os.path.join("static", "images", name))

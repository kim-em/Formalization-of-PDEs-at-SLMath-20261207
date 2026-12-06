#!/usr/bin/env python3
"""Shared SVG helpers and palette, copied from the top of Joachim Breitner's
tools/figures.py (github.com/nomeata/lean-trust-uni-freiburg), which follows
Leo's SViL 2026 deck. Each tools/fig_*.py module uses these."""
from html import escape

FONT = "'Source Sans 3', 'Helvetica Neue', Arial, sans-serif"
RUST = "#a55328"  # the deck's accent (Kim's choice; not in the reference palette)
INK = "#0f172a"
MUTED = "#64748b"
LINE = "#94a3b8"
BLUE = "#0073A3"
TEAL = "#0891b2"
BLUE_BG = "#eff6ff"


def svg(w, h, title, body):
    # aria-label rather than <title>: a <title> shows up as a hover tooltip on the slide.
    return (f'<svg viewBox="0 0 {w} {h}" xmlns="http://www.w3.org/2000/svg" role="img" '
            f'aria-label="{escape(title)}" font-family="{FONT}">\n' + "\n".join(body) + "\n</svg>\n")


def text(x, y, s, size=26, weight=400, fill=INK, anchor="middle", extra=""):
    return (f'<text x="{x}" y="{y}" font-size="{size}" font-weight="{weight}" fill="{fill}" '
            f'text-anchor="{anchor}"{extra}>{s}</text>')


def rect(x, y, w, h, rx=10, fill="#ffffff", stroke=None, sw=1.5, extra=""):
    st = f' stroke="{stroke}" stroke-width="{sw}"' if stroke else ""
    return f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="{rx}" fill="{fill}"{st}{extra}/>'


def arrow(x1, y1, x2, y2, color=LINE, sw=3, head=12, dash=False):
    import math
    a = math.atan2(y2 - y1, x2 - x1)
    bx, by = x2 - head * math.cos(a), y2 - head * math.sin(a)
    px, py = head * 0.6 * -math.sin(a), head * 0.6 * math.cos(a)
    d = ' stroke-dasharray="8 6"' if dash else ""
    return (f'<line x1="{x1}" y1="{y1}" x2="{bx:.1f}" y2="{by:.1f}" stroke="{color}" stroke-width="{sw}"{d}/>'
            f'<polygon points="{x2},{y2} {bx + px:.1f},{by + py:.1f} {bx - px:.1f},{by - py:.1f}" fill="{color}"/>')

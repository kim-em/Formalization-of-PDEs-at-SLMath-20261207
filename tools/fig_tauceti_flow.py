#!/usr/bin/env python3
"""How a Tau Ceti PR flows: humans own the roadmaps and rubrics, AI does the rest.

Adapted from Jane Shi's "How the pieces fit together" (Fields Institute, Nov 16, 2026).
"""
from svgkit import *

FLOW_INK = "#1e293b"
HUMAN_BG = "#fbf6f2"
W, H = 1800, 520

LABEL = ("Humans write the roadmaps and own the review rubrics. An agent writes a PR against a roadmap; "
         "CI checks it builds, passes the linters, and has no sorry. Another agent reviews it against the "
         "rubrics, requesting changes until it approves. The merge queue lands it in the Tau Ceti library.")


def box(x, y, w, h, lines, human=False, sub=None):
    stroke, fill = (RUST, HUMAN_BG) if human else (BLUE, BLUE_BG)
    out = [rect(x, y, w, h, rx=10, fill=fill, stroke=stroke, sw=2.5)]
    n = len(lines) + (1 if sub else 0)
    y0 = y + h / 2 - (n - 1) * 17 + 10
    for i, s in enumerate(lines):
        out.append(text(x + w / 2, y0 + 34 * i, escape(s), size=28, weight=600, fill=FLOW_INK))
    if sub:
        out.append(text(x + w / 2, y0 + 34 * len(lines), escape(sub), size=22, fill=MUTED))
    return out


def library(x, y, w, h, label, sub=None):
    """A plain ink-outlined box for the libraries (neither human- nor AI-owned)."""
    out = [rect(x, y, w, h, rx=10, fill="#ffffff", stroke=FLOW_INK, sw=3)]
    if sub:
        out.append(text(x + w / 2, y + h / 2 - 4, escape(label), size=28, weight=700, fill=FLOW_INK))
        out.append(text(x + w / 2, y + h / 2 + 26, escape(sub), size=22, fill=MUTED))
    else:
        out.append(text(x + w / 2, y + h / 2 + 10, escape(label), size=28, weight=700, fill=FLOW_INK))
    return out


def figure():
    out = []
    BH = 120
    ry = 150  # main row
    cols = [(0, 220), (310, 310), (790, 250), (1190, 230), (1510, 286)]
    (x0, w0), (x1, w1), (x2, w2), (x3, w3), (x4, w4) = cols
    mid = ry + BH / 2
    out += box(x0, ry, w0, BH, ["Roadmaps"], human=True)
    out += box(x1, ry, w1, BH, ["Agent writes a PR"], sub="CI: build, lint, no sorry")
    out += box(x2, ry, w2, BH, ["Another agent", "reviews"])
    out += box(x3, ry, w3, BH, ["Merge queue"])
    out += library(x4, ry, w4, BH, "Tau Ceti library")
    # forward arrows along the row
    out.append(arrow(x0 + w0 + 8, mid, x1 - 8, mid, color=MUTED, sw=3, head=14))
    out.append(arrow(x1 + w1 + 8, mid - 18, x2 - 8, mid - 18, color=MUTED, sw=3, head=14))
    out.append(arrow(x2 + w2 + 8, mid, x3 - 8, mid, color=MUTED, sw=3, head=14))
    out.append(text((x2 + w2 + x3) / 2, mid - 16, "approved", size=22, fill=MUTED))
    out.append(arrow(x3 + w3 + 8, mid, x4 - 8, mid, color=MUTED, sw=3, head=14))
    # changes requested: back from review to the PR
    out.append(arrow(x2 - 8, mid + 18, x1 + w1 + 8, mid + 18, color=MUTED, sw=3, head=14, dash=True))
    out.append(text((x1 + w1 + x2) / 2, mid + 50, "changes", size=22, fill=MUTED))
    out.append(text((x1 + w1 + x2) / 2, mid + 74, "requested", size=22, fill=MUTED))
    # review rubrics, below the reviewer
    rby = ry + BH + 110
    out += box(x2, rby, w2, BH, ["Review rubrics"], human=True)
    out.append(arrow(x2 + w2 / 2, rby - 8, x2 + w2 / 2, ry + BH + 8, color=MUTED, sw=3, head=14))
    # legend
    ly = 40
    out.append(rect(0, ly, 34, 34, rx=6, fill=HUMAN_BG, stroke=RUST, sw=2.5))
    out.append(text(48, ly + 26, "owned by humans", size=24, fill=FLOW_INK, anchor="start"))
    out.append(rect(300, ly, 34, 34, rx=6, fill=BLUE_BG, stroke=BLUE, sw=2.5))
    out.append(text(348, ly + 26, "done by AI", size=24, fill=FLOW_INK, anchor="start"))
    return svg(W, H, LABEL, out)


FIGURES = {"tauceti-flow.svg": figure}

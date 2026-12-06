#!/usr/bin/env python3
"""How a Tau Ceti PR flows: humans own the roadmaps and rubrics, AI does the rest.

Adapted from Jane Shi's "How the pieces fit together" (Fields Institute, Nov 16, 2026).

Each box is a <g class="flow-box flow-NAME">, and arrows are <g class="flow-arrow">, so the
"How does Tau Ceti work?" slides can highlight one box at a time from CSS (static/deck.css,
`.flow-focus-NAME`). NAME is one of roadmaps, pr, review, rubrics, queue, library.
"""
from svgkit import *

FLOW_INK = "#1e293b"
HUMAN_BG = "#fbf6f2"
W, H = 1800, 350

LABEL = ("Humans write the roadmaps and own the review rubrics. An agent writes a PR against a roadmap; "
         "CI checks it builds, passes the linters, and has no sorry. Another agent reviews it against the "
         "rubrics, requesting changes until it approves. The merge queue lands it in the Tau Ceti library.")


def group(cls, items):
    return [f'<g class="{cls}">'] + items + ["</g>"]


def box(name, x, y, w, h, lines, human=False, sub=None):
    stroke, fill = (RUST, HUMAN_BG) if human else (BLUE, BLUE_BG)
    out = [rect(x, y, w, h, rx=10, fill=fill, stroke=stroke, sw=2.5)]
    n = len(lines) + (1 if sub else 0)
    y0 = y + h / 2 - (n - 1) * 17 + 10
    for i, s in enumerate(lines):
        out.append(text(x + w / 2, y0 + 34 * i, escape(s), size=28, weight=600, fill=FLOW_INK))
    if sub:
        out.append(text(x + w / 2, y0 + 34 * len(lines), escape(sub), size=22, fill=MUTED))
    return group(f"flow-box flow-{name}", out)


def library(name, x, y, w, h, label):
    """A plain ink-outlined box for the library (neither human- nor AI-owned)."""
    return group(f"flow-box flow-{name}", [
        rect(x, y, w, h, rx=10, fill="#ffffff", stroke=FLOW_INK, sw=3),
        text(x + w / 2, y + h / 2 + 10, escape(label), size=28, weight=700, fill=FLOW_INK)])


def link(*items):
    return group("flow-arrow", list(items))


def figure():
    out = []
    BH = 120
    ry = 10  # main row
    cols = [(0, 220), (310, 310), (790, 250), (1190, 230), (1510, 286)]
    (x0, w0), (x1, w1), (x2, w2), (x3, w3), (x4, w4) = cols
    mid = ry + BH / 2
    rby = ry + BH + 90  # review rubrics row
    # arrows first, so highlighted boxes sit on top of them
    out += link(arrow(x0 + w0 + 8, mid, x1 - 8, mid, color=MUTED, sw=3, head=14))
    out += link(arrow(x1 + w1 + 8, mid - 18, x2 - 8, mid - 18, color=MUTED, sw=3, head=14))
    out += link(arrow(x2 - 8, mid + 18, x1 + w1 + 8, mid + 18, color=MUTED, sw=3, head=14, dash=True),
                text((x1 + w1 + x2) / 2, mid + 50, "changes", size=22, fill=MUTED),
                text((x1 + w1 + x2) / 2, mid + 74, "requested", size=22, fill=MUTED))
    out += link(arrow(x2 + w2 + 8, mid, x3 - 8, mid, color=MUTED, sw=3, head=14),
                text((x2 + w2 + x3) / 2, mid - 16, "approved", size=22, fill=MUTED))
    out += link(arrow(x3 + w3 + 8, mid, x4 - 8, mid, color=MUTED, sw=3, head=14))
    out += link(arrow(x2 + w2 / 2, rby - 8, x2 + w2 / 2, ry + BH + 8, color=MUTED, sw=3, head=14))
    out += box("roadmaps", x0, ry, w0, BH, ["Roadmaps"], human=True)
    out += box("pr", x1, ry, w1, BH, ["Agent writes a PR"], sub="CI: build, lint, no sorry")
    out += box("review", x2, ry, w2, BH, ["Another agent", "reviews"])
    out += box("queue", x3, ry, w3, BH, ["Merge queue"])
    out += library("library", x4, ry, w4, BH, "Tau Ceti library")
    out += box("rubrics", x2, rby, w2, BH, ["Review rubrics"], human=True)
    # legend, stacked in the bottom right
    lx = x4 + 30
    legend = []
    for i, (label, fill, stroke) in enumerate([("owned by humans", HUMAN_BG, RUST),
                                                ("done by AI", BLUE_BG, BLUE)]):
        ly = rby + 22 + 50 * i
        legend.append(rect(lx, ly, 34, 34, rx=6, fill=fill, stroke=stroke, sw=2.5))
        legend.append(text(lx + 48, ly + 26, label, size=24, fill=FLOW_INK, anchor="start"))
    out += group("flow-legend", legend)
    return svg(W, H, LABEL, out)


FIGURES = {"tauceti-flow.svg": figure}

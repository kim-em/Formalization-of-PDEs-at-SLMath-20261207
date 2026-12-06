# Tau Ceti and Formal Commons

Slides for a talk by Kim Morrison at the SLMath workshop on the formalization of PDEs, 7 December 2026, built with [Verso](https://github.com/leanprover/verso-slides). The printable deck is `Tau-Ceti-and-Formal-Commons.pdf`.

The deck follows the architecture and look of [Joachim Breitner's Freiburg slides](https://github.com/nomeata/lean-trust-uni-freiburg) (theme from Leonardo de Moura's SViL deck):

- `Slides.lean` holds all the content, as Verso markup. Each top-level `#` heading starts a slide; speaker notes go between `:::notes` and `:::` (press **S** in the deck for speaker view). Slide states: `title` (title and closing slides), `full-figure`, and `dense` (smaller type for long lists). `:::footer` adds a source line at the bottom of a slide. `{evidence "name" "url"}[text]` (defined in `Evidence.lean`) links `text` to `url` and, in the HTML deck, shows `static/images/evidence/name.png` on hover.
- `tools/figures.py` generates the SVG figures in `static/images/` (timeline, quality metrics, Formal Frontier graph, Formal Commons diagrams) from the data in `tools/fig_*.py`. `tools/svgkit.py` holds the shared palette and drawing helpers, taken from Joachim's `tools/figures.py`.
- `static/custom.css` and `static/layout.css` are copied verbatim from Joachim's deck. `static/deck.css` holds the few additions this deck needs.
- `Main.lean` builds the deck at 1920×1080, copies the stylesheets and fonts, and inlines the SVG figures (so they use the slide font and their links work).

Source Sans 3 and DejaVu Sans Mono (the free font Menlo derives from) are bundled in `static/fonts/` with their licenses.

## Build and preview

With Lean installed through Elan, run these commands from this directory.

```sh
python3 tools/figures.py
lake exe generate-slides
python3 -m http.server --bind 127.0.0.1 --directory _slides 8000
```

Open <http://127.0.0.1:8000/>.

## PDF

Run `node slides-pdf.mjs` (Node.js 22 or later, Chromium, `pdfinfo` and `pdfunite`) to regenerate the figures, rebuild the HTML and print each slide to `Tau-Ceti-and-Formal-Commons.pdf`. Set `CHROMIUM` to the browser executable if it is outside your `PATH`. With `--watch` it rebuilds whenever a source changes. On Kim's machine this runs as the user service `slmath-pdf-watch.service` (`journalctl --user -u slmath-pdf-watch.service -f` to follow it).

## Refreshing the Tau Ceti growth chart

Open https://taucetiproject.org/growth.html#loc in Chromium and select Dark and All. In the DevTools console, set the chart's container to 520px:

```js
document.querySelector('#loc svg[aria-label="Lines of Lean by day"]').parentElement.style.width = '520px';
```

After it redraws, select that SVG in Elements and choose Capture node screenshot. Save it as `static/images/tauceti-growth.png`, and update the date, counts and alt text in `Slides.lean` from https://taucetiproject.org/data/library-loc.json.

## Lean FRO decks

| Talk | What to look for | Links |
| --- | --- | --- |
| **Lean – Architecture, Meaning and Trust**, Joachim Breitner, Universität Freiburg, 17 Nov 2026 | A worked Lean example early in the talk and the build driver for styling and figures | [Deck](https://nomeata.github.io/lean-trust-uni-freiburg/) · [Slides.lean](https://github.com/nomeata/lean-trust-uni-freiburg/blob/master/Slides.lean) · [Repository](https://github.com/nomeata/lean-trust-uni-freiburg) |
| **Customizing the World with Lean**, Sebastian Ullrich, Lambda World, 30 Oct 2026 | Incremental reveals, section breaks, and a slide that shows its own Verso source | [Deck](https://lean-lang.org/presentations/20261030_Lambda_World/) · [Slides.lean](https://github.com/leanprover/presentations/blob/master/20261030_Lambda_World/Slides.lean) · [Project directory](https://github.com/leanprover/presentations/tree/master/20261030_Lambda_World) |
| **Verso Blueprint: Reimagining Blueprints for the AI Era**, Emilio Jesús Gallego Arias, ForMath Seminar, 21 Sep 2026 | Vertical slides and an interactive excerpt from the Fermat’s Last Theorem blueprint | [Deck](https://ejgallego.github.io/2026-09-21-formath-verso-blueprint-slides/) · [Slides.lean](https://github.com/ejgallego/2026-09-21-formath-verso-blueprint-slides/blob/main/Slides.lean) · [Repository](https://github.com/ejgallego/2026-09-21-formath-verso-blueprint-slides) |

The build follows the [official slides template for Lean v4.36.0](https://github.com/leanprover/verso-templates/tree/da987ff2edfe1c52eab0c98f4f21f492f71413e9/slides).

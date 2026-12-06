# Maintaining the deck

- `Slides.lean`: all content, as Verso markup. Slide states: `title`, `full-figure`, `dense` (smaller type for long lists). `:::footer` adds a source line. `{evidence "name" "url"}[text]` (from `Evidence.lean`) links `text` to `url` and shows `static/images/evidence/name.png` on hover in the HTML deck.
- `tools/figures.py` regenerates the SVGs in `static/images/` from `tools/fig_*.py`; CI checks they are up to date.
- `static/custom.css` and `static/layout.css` are verbatim from Joachim Breitner's deck; additions go in `static/deck.css`.
- `node slides-pdf.mjs --watch` rebuilds the HTML and PDF on every change (needs Chromium, `pdfinfo`, `pdfunite`; set `CHROMIUM` if Chromium is not on `PATH`).

## Refreshing the Tau Ceti growth chart

Open https://taucetiproject.org/growth.html#loc in Chromium and select Dark and All. In the DevTools console, set the chart's container to 520px:

```js
document.querySelector('#loc svg[aria-label="Lines of Lean by day"]').parentElement.style.width = '520px';
```

After it redraws, select that SVG in Elements and choose Capture node screenshot. Save it as `static/images/tauceti-growth.png`, and update the date, counts and alt text in `Slides.lean` from https://taucetiproject.org/data/library-loc.json.

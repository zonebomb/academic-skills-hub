---
name: slides
description: >-
  Create, edit, and verify PowerPoint decks (.pptx) with python-pptx: 16:9 layout,
  typographic scale, title/section/content/two-column/data slides, tables, native
  charts, images with preserved aspect ratio, speaker notes, and CJK typography. Use
  when the user wants a slide deck, a talk, a pitch, or an existing .pptx edited.
  Runs on plain Python — no PowerPoint, no Node, no artifact-tool package required.
---

# PowerPoint decks with python-pptx

A deck is an argument delivered in pages. Every slide carries one claim, stated in its
title, supported by the body. Default template styling is a failure mode, not a starting
point.

## Runtime contract

- Library: `python-pptx` 1.0.x (`python -c "import pptx; print(pptx.__version__)"`).
- Output `.pptx` only. Legacy `.ppt` is not supported.
- **No text measurement, no rendering.** python-pptx cannot lay out or rasterise text,
  so overflow is prevented by arithmetic (font size × characters × box width) and
  checked by the verification script — not by looking at a picture.
- PowerPoint computes nothing for you, but charts carry their own embedded workbook, so
  chart data is real, not an image.

## Deck setup (do this first, every time)

```python
from pptx import Presentation
from pptx.util import Inches, Pt, Emu

prs = Presentation()
prs.slide_width, prs.slide_height = Inches(13.333), Inches(7.5)   # 16:9; default is 4:3
BLANK = prs.slide_layouts[6]        # layout index 6 = blank in the default template
```

Margins and grid, used by every builder below:

| Token | Value | Use |
|---|---|---|
| `LEFT` / `RIGHT` margin | 0.7 in | content never touches the edge |
| `TOP` margin | 0.55 in | title band starts here |
| Title band height | 0.9 in | one line, 30–40 pt bold |
| Body top | 1.65 in | content begins below the title rule |
| Footer baseline | 7.05 in | 10 pt, page number right-aligned |

## Typographic scale

Choose one scale and never improvise outside it. Sizes are for a 13.33 in-wide slide.

| Role | Size | Weight |
|---|---|---|
| Cover title | 44–54 pt | bold |
| Slide title (claim) | 30–34 pt | bold |
| Section label / kicker | 12–14 pt | semibold, letterspaced, accent colour |
| Body | 18–20 pt | regular |
| Table body / chart labels | 12–14 pt | regular |
| Footnote / source | 10–11 pt | regular, muted |

Rules: at most two typefaces (one for headings, one for body); at most 6 bullets per
slide and at most ~14 words per bullet; body text left-aligned unless the block is a
single quote; line spacing 1.1–1.25; never centre a multi-line body paragraph.

## Palette

Pick 3–4 colours and assign by role, then reuse for the whole deck:

```python
from pptx.dml.color import RGBColor
INK    = RGBColor(0x1A, 0x1A, 0x1A)   # body text
MUTED  = RGBColor(0x5F, 0x6B, 0x7A)   # footnotes, axis labels
ACCENT = RGBColor(0x1F, 0x38, 0x64)   # titles, rules, key numbers
SURFACE= RGBColor(0xF2, 0xF5, 0xF9)   # panel / table header fill
```

Contrast: body text on surface must stay ≥ 4.5:1 — check by eye against the hex values,
and never put white text on a light accent tint.

## Building blocks

**Slide + claim title + rule.**

```python
from pptx.enum.text import PP_ALIGN, MSO_ANCHOR, MSO_AUTO_SIZE

def add_slide(prs, title, kicker=None):
    s = prs.slides.add_slide(prs.slide_layouts[6])
    tb = s.shapes.add_textbox(Inches(0.7), Inches(0.55), Inches(11.93), Inches(0.9))
    tf = tb.text_frame
    tf.word_wrap = True
    tf.auto_size = MSO_AUTO_SIZE.NONE          # we control size; never let PPT shrink silently
    tf.vertical_anchor = MSO_ANCHOR.MIDDLE
    p = tf.paragraphs[0]
    p.alignment = PP_ALIGN.LEFT
    p.line_spacing = 1.0
    r = p.add_run(); r.text = title
    r.font.size, r.font.bold, r.font.color.rgb = Pt(32), True, ACCENT
    if kicker:
        k = s.shapes.add_textbox(Inches(0.7), Inches(0.2), Inches(8.0), Inches(0.3))
        kp = k.text_frame.paragraphs[0]; kp.alignment = PP_ALIGN.LEFT
        kr = kp.add_run(); kr.text = kicker.upper()
        kr.font.size, kr.font.bold, kr.font.color.rgb = Pt(12), True, MUTED
    # 1 pt accent rule under the title
    from pptx.enum.shapes import MSO_SHAPE
    rule = s.shapes.add_shape(MSO_SHAPE.RECTANGLE, Inches(0.7), Inches(1.45),
                              Inches(11.93), Pt(1.5))
    rule.fill.solid(); rule.fill.fore_color.rgb = ACCENT
    rule.line.fill.background()
    rule.shadow.inherit = False
    return s
```

**Bullets.** `tf.text` replaces everything and gives one run per paragraph — set the
style on each paragraph's run, not on the frame.

```python
def add_bullets(slide, items, top=1.75, left=0.7, width=11.9, size=20, gap=10):
    tb = slide.shapes.add_textbox(Inches(left), Inches(top), Inches(width), Inches(4.9))
    tf = tb.text_frame; tf.word_wrap = True; tf.auto_size = MSO_AUTO_SIZE.NONE
    for i, item in enumerate(items):
        p = tf.paragraphs[0] if i == 0 else tf.add_paragraph()
        p.level = 0
        p.space_after = Pt(gap)
        p.line_spacing = 1.2
        r = p.add_run()
        r.text = f"•  {item}"
        r.font.size, r.font.color.rgb = Pt(size), INK
```

**Two-column compare.** Budget the widths so both columns end at the same right margin:
`left column 5.6 in`, `gutter 0.6 in`, `right column 5.6 in` on a 11.93 in content width.

**Table.**

```python
rows, cols = len(data) + 1, len(data[0])
shp = slide.shapes.add_table(rows, cols, Inches(0.7), Inches(1.75),
                             Inches(11.9), Inches(0.4 * rows))
tbl = shp.table
tbl.first_row = True
tbl.columns[0].width = Inches(4.2)          # set widths after creation; they do not auto-fit
for j, w in enumerate([4.2, 2.4, 2.6, 2.7]):
    tbl.columns[j].width = Inches(w)
hdr = tbl.rows[0]
for j, name in enumerate(data[0]):
    cell = hdr.cells[j]
    cell.fill.solid(); cell.fill.fore_color.rgb = ACCENT
    cell.margin_left = cell.margin_right = Inches(0.08)
    p = cell.text_frame.paragraphs[0]
    p.alignment = PP_ALIGN.LEFT
    r = p.add_run(); r.text = name
    r.font.size, r.font.bold, r.font.color.rgb = Pt(13), True, RGBColor(0xFF, 0xFF, 0xFF)
```

python-pptx has no cell-border API. If a grid is required, set it on the XML
(`cell._tc.get_or_add_tcPr()` with `a:lnL/lnR/lnT/lnB`) — or rely on banded fills, which
read better on a projector anyway.

**Native chart** (editable by the user, unlike an image):

```python
from pptx.chart.data import CategoryChartData
from pptx.enum.chart import XL_CHART_TYPE, XL_LEGEND_POSITION

cd = CategoryChartData()
cd.categories = ["2022", "2023", "2024", "2025"]
cd.add_series("Revenue", (12.4, 15.1, 18.9, 22.3))
cd.add_series("Cost",    (9.8, 11.2, 12.4, 13.1))
ch = slide.shapes.add_chart(XL_CHART_TYPE.COLUMN_CLUSTERED, Inches(0.7), Inches(1.8),
                            Inches(7.6), Inches(4.6), cd).chart
ch.has_title = True; ch.chart_title.text_frame.text = "Revenue vs. cost (USD m)"
ch.has_legend = True; ch.legend.position = XL_LEGEND_POSITION.BOTTOM
ch.legend.include_in_layout = False
ch.plots[0].has_data_labels = True
ch.plots[0].data_labels.font.size = Pt(11)
ch.value_axis.has_major_gridlines = True
ch.value_axis.tick_labels.font.size = Pt(11)
ch.category_axis.tick_labels.font.size = Pt(11)
```

**Image.** Pass exactly one of `width`/`height` to keep the aspect ratio.

```python
pic = slide.shapes.add_picture("fig.png", Inches(0.7), Inches(1.8), width=Inches(6.0))
# then vertically centre within the body band using pic.height
```

**Speaker notes.**

```python
slide.notes_slide.notes_text_frame.text = "Say: the point is X because Y. Pause before Z."
```

**Non-Latin text (CJK).** `font.name` sets only the Latin typeface; Chinese characters
fall back to a different face and the deck looks broken. Set the East Asian typeface too:

```python
from pptx.oxml.ns import qn

def set_cjk_font(run, name="Microsoft YaHei"):
    rPr = run._r.get_or_add_rPr()
    ea = rPr.find(qn("a:ea"))
    if ea is None:
        ea = rPr.makeelement(qn("a:ea"), {})
        latin = rPr.find(qn("a:latin"))
        latin.addnext(ea) if latin is not None else rPr.append(ea)
    ea.set("typeface", name)
```

Call it on every run that contains Chinese, alongside `run.font.name = name`.

## Workflow

1. **Outline first.** One line per slide: the claim, the evidence, the visual. If a
   slide has no claim in its title, it is not a slide yet.
2. **Pick the slide type** — cover, section divider, bullets, two-column, table, chart+takeaway, quote, closing — and reuse the same builder for every instance.
3. **Build** in script form (one `.py` per deck, re-runnable), writing to a
   project-local `out/` directory.
4. **Verify** with the script in `## Verification`.
5. **Deliver** the absolute path, slide count, and any slide whose text is at risk.

## Completion criteria

- 16:9, every shape inside the safe area, nothing within 0.5 in of an edge.
- One claim per title, ≤ 6 bullets, body ≥ 18 pt, footnotes ≥ 10 pt.
- Numbered slides have a page number; sourced data has a source line.
- Charts are native and labelled; images are undistorted.
- Re-running the build script reproduces the deck byte-for-byte in content.

## Verification

No renderer is required; this catches the failures that actually occur.

```python
from pptx import Presentation

prs = Presentation("out/deck.pptx")
W, H = prs.slide_width, prs.slide_height
problems = []
for i, slide in enumerate(prs.slides, 1):
    if not any(sh.has_text_frame and sh.text_frame.text.strip() for sh in slide.shapes):
        problems.append(f"slide {i}: empty")
    for sh in slide.shapes:
        if sh.left is None:
            continue
        if sh.left < 0 or sh.top < 0 or sh.left + sh.width > W or sh.top + sh.height > H:
            problems.append(f"slide {i}: '{sh.name}' outside slide bounds")
        if not sh.has_text_frame:
            continue
        tf = sh.text_frame
        usable_pt = (sh.width / 12700) - 15            # width in pt minus insets
        have_pt = sh.height / 12700
        for p in tf.paragraphs:
            text = "".join(r.text for r in p.runs).strip()
            if not text:
                continue
            size = max((r.font.size.pt for r in p.runs if r.font.size), default=18)
            # 0.5 em per Latin character, 1.0 em per CJK character
            cjk = sum(1 for ch in text if "\u4e00" <= ch <= "\u9fff")
            em = (len(text) - cjk) * 0.5 + cjk
            if not tf.word_wrap:
                # no wrap: text runs sideways off the box (and usually off the slide)
                if em * size > usable_pt:
                    problems.append(f"slide {i}: '{sh.name}' not wrapping — "
                                    f"text {em * size:.0f}pt wide in a {usable_pt:.0f}pt box")
                continue
            lines = max(1, -(-int(em * size) // int(usable_pt)))
            need_pt = lines * size * 1.2                   # line height only
            if need_pt > have_pt * 1.15:                   # tolerance for insets
                problems.append(f"slide {i}: overflow risk in '{sh.name}' "
                                f"({lines} lines need {need_pt:.0f}pt, box {have_pt:.0f}pt)")
print("\n".join(problems) or "no structural problems")
print("slides:", len(prs.slides))
```

Fix reported overflow by shortening the text, dropping the font size one step on the
scale, or widening the box — in that order. Do not add a second text box to hold the
spill. A "not wrapping" report means you forgot `tf.word_wrap = True`; python-pptx text
boxes do not wrap by default, and the text slides off the edge instead of growing down.

If LibreOffice is present, an optional visual pass is
`soffice --headless --convert-to pdf out/deck.pptx`. Otherwise treat the script above as
the contract.

**Optional: real rendering.** If PowerPoint is installed (check
`reg query "HKLM\SOFTWARE\Classes\PowerPoint.Application\CurVer"`), export every slide to
PNG and actually look at them. This is the only way to catch a dropped shadow, a clipped
table column, or CJK falling back to the wrong face.

```python
import os, win32com.client as win32
root = os.path.abspath("out")
png = os.path.join(root, "png"); os.makedirs(png, exist_ok=True)
app = win32.DispatchEx("PowerPoint.Application")
try:
    pres = app.Presentations.Open(os.path.join(root, "deck.pptx"), True, False, False)
    pres.SaveAs(png, 18)          # 18 = ppSaveAsPNG, one file per slide
    pres.Close()
finally:
    app.Quit()
```

Then read the PNGs back with an image-capable viewer and fix what the arithmetic missed.
On the first run of this skill, the render is what confirmed two things the structural
check cannot see: CJK text only kept the intended face because `a:ea` was set, and the
table header band only reads as intended once the accent fill is applied to `rows[0]`
cells rather than to the table's default style.

## Known gotchas

| Symptom | Cause / fix |
|---|---|
| Deck is 4:3 despite `Inches(13.333)` | Sizes set after slides were added, or after `prs.save` |
| Chinese text renders in a different face | Set `a:ea` typeface with the helper above, not just `font.name` |
| Text shrinks unpredictably in PowerPoint | Leave `auto_size = MSO_AUTO_SIZE.NONE` and size the box yourself |
| Everything is Calibri | python-pptx never applies theme fonts to runs; set `font.name` per run |
| Bullet indent wrong | `paragraph.level` only works with list styles from a layout; for blank slides prepend "•  " |
| `slide.shapes.title` is `None` | Blank layout has no title placeholder — add a text box instead |
| Table columns ignore widths | Set `tbl.columns[j].width` after `add_table`; heights auto-grow |
| Chart data wrong type | Pass numbers, not strings; `CategoryChartData` serialises to its own workbook |
| Image stretched | Pass only `width=` or only `height=` |
| Shape has a drop shadow you did not ask for | `shape.shadow.inherit = False` |
| Default layout leaves "Click to add text" | Use layout 6 (blank) and explicit text boxes |
| Text runs off the right edge instead of wrapping | `text_frame.word_wrap` unset — add text boxes do not wrap by default |

## Codex-era material

`codex-only/` holds the original artifact-tool/JavaScript deck builders
(`build_pro_deck_template.js`, `init_pro_deck_builder_js.js`,
`pro_deck_quality_check.js`), their prompts, and the agent config — reference only.
None of it runs on this runtime; the python-pptx builders above replace it.

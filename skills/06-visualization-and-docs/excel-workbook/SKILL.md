---
name: excel-workbook
description: >-
  Create, edit, analyze, and style Excel workbooks (.xlsx/.xlsm/.csv) with openpyxl:
  formulas, number formats, conditional formatting, data validation, tables, charts,
  merged header bands, freeze panes, and print setup. Use when the user wants a
  spreadsheet, financial model, dashboard, tracker, or report workbook, or wants an
  existing workbook edited without losing its formatting. Runs on plain Python — no
  Excel, no Node, no artifact-tool package required.
---

# Excel workbooks with openpyxl

You are authoring a **document**, not a grid. A workbook that a finance or research
analyst would accept has a title band, section headers, semantic number formats, a
visible summary area, and formulas that survive the user's edits.

This skill is self-contained: every API below exists in `openpyxl` 3.1.x.

## Runtime contract

- Library: `openpyxl` (verify: `python -c "import openpyxl; print(openpyxl.__version__)"`).
- `Pillow` is needed only for embedding images. `pandas` is optional, for analysis.
- **openpyxl has no formula engine.** Formulas are written as strings and computed by
  Excel/WPS/LibreOffice when the user opens the file. Never claim a computed result you
  did not compute yourself in Python or verify from a recalculated file.
- Reading with `load_workbook(path, data_only=True)` returns **cached** values only. On a
  file openpyxl itself wrote, every formula cell reads back as `None`. That is expected.
- Write `.xlsx`/`.xlsm` only. `.xls` is not supported.

## Workflow

1. **Plan the layout before writing cells.** Decide the zones: title band, summary/KPI
   panel, primary table, and (if used) chart area. Decide which cells are inputs and
   which are formulas.
2. **Build** values, then formulas, then number formats, then styling, then tables,
   charts, validation, and conditional formatting. Checkpoint-save a working file before
   adding charts — chart XML is the most common source of a corrupt file.
3. **Verify** with the reload script in `## Verification`. Structural checks only;
   there is no renderer to look at.
4. **Deliver** the absolute path, the sheets and ranges you built, and what the user
   must recalculate (nothing, if Excel opens it) or fill in.

## Build rules

```python
from openpyxl import Workbook
from openpyxl.styles import Font, PatternFill, Alignment, Border, Side
from openpyxl.utils import get_column_letter

wb = Workbook()
ws = wb.active
ws.title = "Dashboard"
ws.sheet_view.showGridLines = False          # structure comes from fills, not gridlines
```

**Writing cells.** There is no range assignment in openpyxl; assign cell by cell (or
`ws.append(list)` per row). For anything beyond ~20k rows, reopen with
`Workbook(write_only=True)` — but `write_only` sheets support almost no formatting
retroactively, so build the layout with normal mode.

```python
ws["A1"] = "Revenue model — FY2026"
ws.merge_cells("A1:H1")
ws["A1"].font = Font(size=18, bold=True, color="FFFFFF")
ws["A1"].fill = PatternFill("solid", fgColor="1F3864")
ws["A1"].alignment = Alignment(horizontal="left", vertical="center")
ws.row_dimensions[1].height = 32
```

Only the **top-left cell** of a merged range is writable. Writing to any other cell in
the merge raises `AttributeError: 'MergedCell' object attribute 'value' is read-only`.

**Layout primitives.**

```python
ws.freeze_panes = "B3"                        # freeze header rows/cols
ws.auto_filter.ref = "A2:H200"                # filter buttons on a plain range
ws.column_dimensions["A"].width = 26          # ~characters, not pixels
ws.row_dimensions[2].height = 22
ws.sheet_properties.tabColor = "1F3864"
```

**Never use both `ws.auto_filter` and a `Table` on the same range.** The table carries
its own filter; the duplicate filter corrupts the file and Excel refuses to open it
(the dialog reads "we found a problem with some content"). Verified on Excel 16.

**Number formats.** Store the raw number, format for display. Never pre-format to text.

```python
cell.number_format = "#,##0.00"
cell.number_format = '"$"#,##0;[Red]-"$"#,##0'
cell.number_format = "0.0%"          # value 0.153
cell.number_format = "yyyy-mm-dd"    # value datetime.date(...)
cell.number_format = "@"             # explicit text
```

**Styles are immutable objects shared between cells.** Assign a new one, or copy:

```python
from copy import copy
cell.font = copy(anchor.font)
cell.fill = copy(anchor.fill)
```

**Borders** need all four sides — a partial `Border()` silently drops sides:

```python
thin = Side(style="thin", color="D9D9D9")
cell.border = Border(left=thin, right=thin, top=thin, bottom=thin)
```

**Tables** (filter buttons + banding + structured references):

```python
from openpyxl.worksheet.table import Table, TableStyleInfo
tab = Table(displayName="RevenueTable", ref="A2:H58")   # ref must include the header row
tab.tableStyleInfo = TableStyleInfo(name="TableStyleMedium2", showRowStripes=True)
ws.add_table(tab)
```

Constraints: names are unique, no spaces; the range must not contain merged cells; the
header row must be unique non-empty strings.

**Data validation.**

```python
from openpyxl.worksheet.datavalidation import DataValidation
dv = DataValidation(type="list", formula1='"Not Started,In Progress,Done"', allow_blank=True)
dv.error, dv.errorTitle = "Pick a value from the list", "Invalid entry"
ws.add_data_validation(dv)
dv.add("D3:D200")                        # or formula1="=Lists!$A$2:$A$4" for a range
```

**Conditional formatting.** Formulas are written relative to the **top-left cell** of
the range.

```python
from openpyxl.formatting.rule import CellIsRule, FormulaRule, ColorScaleRule, DataBarRule
red = PatternFill("solid", fgColor="FFC7CE")
ws.conditional_formatting.add("E3:E200", CellIsRule(operator="lessThan", formula=["0"],
                                                    fill=red, font=Font(color="9C0006")))
ws.conditional_formatting.add("F3:F200", FormulaRule(formula=["$F3>0.2"], fill=PatternFill("solid", fgColor="C6EFCE")))
ws.conditional_formatting.add("G3:G200", ColorScaleRule(start_type="min", start_color="F8696B",
                                                          end_type="max", end_color="63BE7B"))
ws.conditional_formatting.add("H3:H200", DataBarRule(start_type="num", start_value=0,
                                                      end_type="max", color="638EC6"))
```

**Charts.** `Reference` must point at the **same worksheet** as the chart — openpyxl
cannot write a chart whose series live on another sheet (Excel shows it empty). If your
data is elsewhere, copy a compact helper range onto the chart's sheet first.

```python
from openpyxl.chart import BarChart, LineChart, Reference
chart = BarChart()
chart.type, chart.style = "col", 10
chart.title = "Revenue by quarter (USD m)"      # put the unit here, not on a rotated axis
chart.height, chart.width = 8, 13               # centimetres
# REQUIRED — without these two lines Excel draws no tick labels and no category labels
chart.x_axis.delete = False
chart.y_axis.delete = False
chart.y_axis.numFmt = '#,##0,,"m"'              # scale big values; long labels get clipped
chart.legend.position = "b"
chart.legend.overlay = False                    # False reserves space; True drops it on the plot
data = Reference(ws, min_col=2, max_col=3, min_row=4, max_row=8)   # row 4 = headers
cats = Reference(ws, min_col=1, min_row=5, max_row=8)
chart.add_data(data, titles_from_data=True)
chart.set_categories(cats)
ws.add_chart(chart, "J4")                       # anchor never overlaps the table
```

All four chart properties above were verified against Excel 16 by exporting to PDF: the
`delete = False` pair is not cosmetic — omit it and the chart renders as bare bars with no
numbers or labels on either axis, and `legend.overlay` defaults to overlapping the
category axis. Also keep the chart inside the print area; anything past the page edge is
silently cut in the PDF even though it is visible on screen.

**Images.** Needs Pillow. Set pixel dimensions explicitly — openpyxl uses the file's DPI
otherwise, which is how logos end up 4 cm wide.

```python
from openpyxl.drawing.image import Image
img = Image("logo.png")
img.width, img.height = 160, 48
ws.add_image(img, "B2")
```

**Print setup** (only when the workbook is meant to be printed):

```python
ws.print_area = "A1:H60"
ws.page_setup.orientation = "landscape"
ws.page_setup.fitToWidth = 1
ws.sheet_properties.pageSetUpPr.fitToPage = True
ws.print_title_rows = "1:2"                # repeat header rows
```

## Quality bar

Read `style_guidelines.md` in this skill directory before styling — it carries the
layout, palette, hierarchy, and chart rules in full. Non-negotiables:

- Three levels of hierarchy: title band, section bands, calm body region.
- Semantic alignment and number formats on every numeric/date column; no `General`.
- Summary/KPI values near the top, driven by formulas, not hardcoded numbers.
- Charts come from a bounded helper range with headers and text x-axis labels, sitting
  beside the data, never on top of it.
- Cite sources in a dedicated column (plain URLs) or in cell comments for model inputs.
- Respect an existing workbook's formatting when editing: read fonts, fills, borders,
  merges and number formats for the touched ranges first, then change only values unless
  the user asked for restyling.

## Verification

Run this after every save. It catches corruption, broken merges, and unformatted numbers
that a human would otherwise find later.

```python
from openpyxl import load_workbook
p = "out/model.xlsx"
wb = load_workbook(p)                      # formulas, not cached values
for ws in wb.worksheets:
    values = sum(1 for row in ws.iter_rows() for c in row if c.value is not None)
    formulas = sum(1 for row in ws.iter_rows() for c in row
                   if isinstance(c.value, str) and c.value.startswith("="))
    general = sum(1 for row in ws.iter_rows() for c in row
                  if isinstance(c.value, (int, float)) and c.number_format == "General")
    print(f"{ws.title}: dims={ws.dimensions} values={values} formulas={formulas} general={general}")
    assert general == 0, f"{ws.title} has unformatted numbers"
    for rng in ws.merged_cells.ranges:
        tl = ws.cell(rng.min_row, rng.min_col)
        assert tl.value is not None, f"empty merged header {rng}"
print("ok")
```

Also grep the file for `#REF!`, `#DIV/0!`, and `#NAME?` strings inside formulas before
delivering — a broken reference you wrote is a bug you can still fix.

**Optional: real recalculation and a visual pass.** If Excel is installed, drive it over
COM — this computes the formulas and proves the file actually opens, which no structural
check can. Find it with
`reg query "HKLM\SOFTWARE\Classes\Excel.Application\CurVer"`; skip silently if absent.

```python
import os, pywintypes, win32com.client as win32
app = win32.DispatchEx("Excel.Application")
app.Visible = False; app.DisplayAlerts = False
try:
    wb = app.Workbooks.Open(os.path.abspath("out/model.xlsx"), UpdateLinks=0, ReadOnly=False)
    app.CalculateFullRebuild()
    print("check:", wb.Worksheets(1).Range("B9").Value2)   # a formula you expect to compute
    wb.SaveAs(os.path.abspath("out/model_recalc.xlsx"))
    wb.ExportAsFixedFormat(0, os.path.abspath("out/model.pdf"))   # render pages to PNG to inspect
    wb.Close(SaveChanges=False)
finally:
    app.Quit()
```

Read the PDF page images back and look at them before calling the layout done — the
defects that matter (clipped charts, invisible axis labels, overflowing header bands) are
invisible to every check above. LibreOffice, if present, is an alternative:
`soffice --headless --convert-to pdf out/model.xlsx`.

## Known gotchas

| Symptom | Cause / fix |
|---|---|
| `MergedCell object attribute 'value' is read-only` | Writing outside the top-left cell of a merge |
| Chart renders empty in Excel | Series reference lives on another sheet — build a same-sheet helper range |
| Chart shows bars but no axis numbers or category labels | Missing `chart.x_axis.delete = False` **and** `chart.y_axis.delete = False` |
| Y-axis numbers are cut in half at the chart's left edge | Tick labels too long — format in thousands/millions (`'#,##0,,"m"'`) or widen the chart |
| Legend sits on top of the category labels | `chart.legend.overlay = False`, and give the chart ≥ 8 cm height |
| Chart is cut off in the PDF but fine on screen | It extends past the print area — widen `ws.print_area` or shrink the chart |
| Excel refuses to open the file ("Workbooks.Open method is invalid") | Sheet-level `auto_filter` on the same range as a `Table`; remove one |
| File opens with "repair" prompt | Partial `Border()` sides, table over merged cells, or duplicate table name |
| Formulas read back as `None` | Expected: openpyxl does not calculate. Excel computes on open |
| Dates show as 5-digit numbers | Store `datetime.date`, not a string, then set `yyyy-mm-dd` |
| Percentages show 1500% | Store `0.15`, not `15` |
| Style changes affect unrelated cells | openpyxl shares style objects — use `copy(cell.font)` |
| `ws.max_row` far too large | Formatting-only rows count. Track your own last row |
| Sheet names in formulas break | Quote names with spaces: `='P&L'!B2` |
| Slow writes on big data | `Workbook(write_only=True)`, but no restyling after the fact |

## Source extraction

For PDF or 10-K/10-Q inputs, extract once into a dict/JSON with `pypdf` or `pdfplumber`,
then write cells from that structure — not with repeated ad-hoc text greps over the same
file. Record file, section and table label next to each number; do not paste long
excerpts into cells.

For financial models, `templates/financial_models.md` in this directory has the sheet
order, forecast conventions, and check-row patterns to follow.

## Codex-era material

`codex-only/` holds the original artifact-tool/JavaScript version of this skill and its
agent config, kept for reference only. Nothing there runs on this runtime.

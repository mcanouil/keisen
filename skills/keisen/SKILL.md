---
name: keisen
description: "Use when authoring, editing, or debugging a Keisen display table in a Typst document: a display-table() call with table-header, table-stub, table-row-group, table-spanner, columns-*, format-*, substitute-*, summary-rows, data-colour, style with cells-* locations, footnotes, themes, or nanoplot cells, with the @preview/keisen package."
license: MIT
metadata:
  author: Mickaël Canouil
---

# Authoring Keisen tables

Keisen builds display tables in Typst from tabular data.
A table is one `display-table()` call: the data first, then directives that each say one thing about the table.
Keisen describes and formats the table, and Typst lays it out.

## Import

```typst
#import "@preview/keisen:0.3.0": *
```

Pin the version to the installed one.
Check it in `llms.txt` or on Typst Universe.

To use Keisen beside Gribouille, import it as a module and write the `keisen.` prefix on every symbol.
Both packages export `theme-minimal`, `format-number` and `format-percent`, and a wildcard import of both lets the last one win without a warning.

```typst
#import "@preview/keisen:0.3.0" as keisen
```

## Mental model

- `data` is an array of dictionaries, one per row, or a dictionary of equal-length arrays, one per column.
- `csv()` gives strings, and a string that holds a plain number, such as `"12.5"` or `"1e-05"`, reads as a number in alignment, formatters, summaries, `data-colour` and nanoplots.
  `"1,234"`, `"12 345"`, `".5"` and `"n/a"` do not.
  A column of numbers sits at the end edge, so write `columns-align(start, columns: "id")` for identifiers such as `"00123"`.
- Directives are plain dictionaries, applied in the order written.
  For a cell and a property, the last matching directive wins, so "format the column, then override a few rows" reads the way it is written.
- `display-table` takes data and directives through one sink.
  Its only named arguments are `theme:` and `spec:`, and any other named argument is an error.
- `columns`, `rows` and `groups` select what a directive applies to.
  `columns` takes `auto`, a name, an array of names, or a predicate `name => bool`.
  `rows` takes `auto`, an index, an array of indices, or a predicate `row => bool`.
  A predicate takes exactly one argument, and a row's position is `row._index`.

## Call shape

```typst
#display-table(
  rows,
  table-header(title: [Majors by field], subtitle: [Counts and shares]),
  table-stub(rowname: "field", label: [Field]),
  columns-label(n: [Majors], share: [Share]),
  columns-align(center, columns: "n"),
  columns-width((field: 4cm, n: 2cm, share: 2cm)),
  format-number("n", decimals: 0),
  format-percent("share", decimals: 0),
  substitute-missing("note", replacement: [None]),
  grand-summary-rows(functions: ("Total": col => col.sum()), columns: "n", format: v => v),
  table-source-note([Source: example data.]),
  theme: theme-minimal(),
)
```

The first argument of `format-*` and `substitute-*` is the `columns` selector, and it is positional.
Writing `columns: "note"` there is an error.

## Use the grammar before raw Typst

| To do this | Use |
| --- | --- |
| Title, subtitle, source notes, footnotes | `table-header`, `table-source-note`, `table-footnote` |
| Row labels and row groups | `table-stub`, `table-row-group` |
| Headers that span columns | `table-spanner` |
| Labels, widths, alignment, order, hiding | `columns-label`, `columns-width`, `columns-align`, `columns-move`, `columns-hide`, `columns-combine` |
| Number, percent, date, currency and other text | `format-number`, `format-percent`, `format-date`, `format-currency`, and the other `format-*` |
| Missing or zero values | `substitute-missing`, `substitute-zero` |
| Totals and group summaries | `summary-rows`, `grand-summary-rows`, with `aggregate-*`; `side: top` puts them above the rows |
| Colour that follows the data | `data-colour` |
| Styling a part of the table | `table-style(style(...), locations: ...)` with a `cells-*` location |
| Small charts in cells | `format-nanoplot` with `nanoplot-*` |
| Look of the whole table | `theme:` and `table-options` |

Reach for raw Typst (`table`, `grid`, `place`) only when none of these can do the job, and say why in a comment.

## Symbol inventory

- Entry point: `display-table`.
- Parts: `table-header`, `table-stub`, `table-row-group`, `table-spanner`, `table-source-note`, `table-footnote`, `table-options`, `table-style`.
- Columns: `columns-align`, `columns-combine`, `columns-hide`, `columns-label`, `columns-move`, `columns-width`.
- Formatters: `format`, `format-bytes`, `format-cell`, `format-currency`, `format-date`, `format-integer`, `format-markup`, `format-nanoplot`, `format-number`, `format-percent`, `format-scientific`.
- Nanoplots: `nanoplot-bar`, `nanoplot-line`, `nanoplot-points`, `nanoplot-value-bar`.
- Substitution and colour: `substitute-missing`, `substitute-zero`, `data-colour`.
- Summaries: `summary-rows`, `grand-summary-rows`, `aggregate-count`, `aggregate-max`, `aggregate-mean`, `aggregate-median`, `aggregate-min`, `aggregate-quantile`, `aggregate-standard-deviation`, `aggregate-sum`.
- Styling: `style`, and the locations `cells-body`, `cells-column-labels`, `cells-column-spanners`, `cells-footnotes`, `cells-grand-summary`, `cells-row-groups`, `cells-source-notes`, `cells-stub`, `cells-stubhead`, `cells-summary`, `cells-title`.
- Themes: `theme-booktabs`, `theme-compact`, `theme-default`, `theme-minimal`.

## Reference protocol

Before you use a symbol, read its `.llms.md` page.
Start from `https://m.canouil.dev/keisen/llms.txt`.
The pages hold the arguments, defaults and types, which this skill does not repeat.

| Topic | Page |
| --- | --- |
| `display-table`, selectors | `reference/display-table#display-table` |
| Header, stub, spanners, notes | `reference/table-parts` |
| Column directives | `reference/columns` |
| Formatters | `reference/formatters` |
| Summaries and aggregations | `reference/aggregations` |
| Nanoplots | `reference/nanoplots` |
| Styling locations | `reference/locations` |
| Themes and options | `reference/themes` |
| Serialised specifications | `reference/serialised` |

## Validate

Compile the document with `typst compile`.
Keisen reports a wrong argument at compile time with the call that caused it and a hint, so read the first error before changing anything.

## When Keisen misbehaves

If a Keisen symbol does not do what its reference page says, stop.
Do not work around it in silence.
Reduce the problem to a minimal document and report it at <https://github.com/mcanouil/keisen/issues/new?template=bug.yml>, with the Typst version and the Keisen version.

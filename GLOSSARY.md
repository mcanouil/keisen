# Keisen internal glossary

Canonical expansions for the terms used across `src/`.
Doc-only: this file documents names already in the code, it does not change any.

## Parts

| Term | Expansion | Notes |
| --- | --- | --- |
| header | title and subtitle block | Rendered as a level-1 native header, never repeated across pages. |
| stubhead | the cell above the stub | Labels the stub column; empty by default. |
| stub | row-name column | Start-aligned unless `columns-align` names it, carries indentation levels. |
| label column | leading column for summary labels | Only on a table with no stub, when a summary names the first column and has a value for it. Empty outside the summary rows. |
| spanner | label spanning adjacent columns | Extra header rows of `colspan` cells above the column labels. |
| row group | labelled block of body rows | Rendered as a level-3 subheader so it repeats across page breaks. |
| body | the data rows | The only rows counted for striping. |
| summary row | aggregated row inside a group | Closes its group, or opens it with `side: top`. Grand summaries do the same for the body. |
| source note | unmarked footer note | Lives in a non-repeating native footer. |
| footnote | marked footer note | Marks are assigned in reading order across parts. |

## Structures

| Term | Expansion | Notes |
| --- | --- | --- |
| spec | display-table specification | The dictionary directives fold into; the contract for generators. |
| directive | one user call | A tagged dictionary such as `(kind: "format", ...)`; mutates nothing. |
| row plan | array of row descriptors | `(part, level, source, stripe, side)`; every layout decision is a lookup into it. `side` is `top` only for a summary row above the rows it covers. |
| `axis-top` | row plan part | The axis row of nanoplot columns, level 2, right after the labels in the repeating header; present only when a renderer draws one. Not addressable by a location. |
| `axis-bottom` | row plan part | The axis row right after the last body row, ahead of any summaries that follow it; present only when a renderer draws one. Not addressable by a location. |
| location | a set of cell addresses | What `cells-*` expands to: `(part, row-id, column-id)`. |
| slots | alignment dictionary | `(sign, prefix, integer, separator, fraction, exponent, suffix)` returned by built-in formatters. |
| accounting form | negative number in parentheses | `negative: "parentheses"`: `(` fills the sign slot and `)` ends the suffix slot, or the exponent slot of a compact number with no suffix. |
| numeric string | string that reads as a number | Digits, with an optional sign, fraction and exponent, such as `"-1.5e3"`; `plain-digits` holds the test. |
| plain digits | numeric string with no exponent | What `plain-digits` returns: `"1e-05"` gives `"0.00001"`. |
| compact number | number with a unit for its size | `compact: true`: `K`, `M`, `B` or `T` fills the exponent slot. |
| fits | per-style slot widths | `(style, fraction, exponent)` for each text style in a numeric column; part of the metrics `styled-metrics` returns. |
| value marker | stand-in for a combine source | Text holding the index between two U+F8FF characters; a combine pattern is called with one per source so its output can be split. |
| glue | text between combined values | The pattern content between two values; starts right after its value, and lines up with other rows only where their values are the same width. |
| compound cell | a split combined cell | `(kind: "compound", pieces, base, full, real)`: value and glue pieces, the pieces of a row that has every value, whether this row is one, and the pattern's own output to fall back on. |
| full row | combined row with every value | A row whose pieces are those of `base`; a row that lacks a value is not full, and its glue never widens the column. |
| selector | column, row, or group filter | `auto`, a name, an array, or a one-argument predicate. |
| option kind | the values that a table option takes | A row of `_KINDS` in `src/theme/options.typ`. Its `kind` names a value that JSON cannot write, and `OPTION-READERS` in `src/spec/serialised.typ` decodes it. |
| renderer | nanoplot renderer | A dictionary `(kind: "nanoplot-renderer", draw, readings, axis)`, with an optional `ink-end`; `nanoplot-line()` and its siblings build one. |
| ink end | where the ink of a plot stops | What the optional `ink-end` of a renderer returns, as a length from the left edge of the plot. A footnote mark sits there; without the key, at the right edge. |
| readings | numbers in a cell value | What a renderer's `readings` function returns; the column's shared domain spans them. `reading-of` gives the number of one value, and alignment and `data-colour` read through it too. |
| `_index` | reserved row key | Position in the input data, not the display position. |
| `PARTS` | the addressable vocabulary | In `src/locations.typ`. Names a part for both the location DSL and the renderer, so a style can never be looked up for a part nothing can address. |

Two vocabularies name parts, and they are not the same list.
`PARTS` names what a location can address; the row plan names what a row *is*, which is a finer distinction: one `row-groups` address covers the `group` rows of the plan, and `source-notes` covers its `source-note` rows.

## Conventions

- Public names use full words: `format-number`, not `fmt-num`.
- British spelling throughout: `colour`, `summarise`, `normalise`.
- Internal helpers are `_`-prefixed. Typst has no privacy, so the prefix marks them as internal rather than hiding them: a wildcard import of `lib.typ` still binds them.

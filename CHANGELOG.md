# Changelog

## Unreleased

- fix: A sign or a leading currency symbol stays beside its digits, so a signed number no longer opens a gap in a column of wider integers. (#135)
- feat: `columns-combine` takes `align: false`, so a pattern that converts its values, such as `float(value.text)`, runs while the other columns stay aligned. (#136)
- fix: A style on `cells-column-spanners()` fills the whole spanner row, including the empty cells beside the spanners and the cell over the stub. (#141)
- feat: A format that names the group column of `table-stub` now formats the group labels. A format with a `rows` selector, `format-cell` or `format-nanoplot` on a column that only groups the rows is now an error. (#143)
- feat: A substitution that names the group column of `table-stub` with `rows: auto` now replaces a matching group label, and wins over a format. A substitution with a `rows` selector on a column that only groups the rows is now an error. (#143)
- fix: A nanoplot with a fixed domain on a table with no rows no longer draws a lone axis above the empty body. (#146)
- fix: A combined value wrapped in an element that adds space, such as `box` or `pad`, no longer splits the column out of line. The cell keeps the layout of the pattern. (#147)
- fix: In a combined column, the text after a value sits right beside it, even beside a bold row or a value with fewer decimals. (#147)

## 0.2.0 (2026-10-26)

### Breaking changes

- feat!: Nanoplot renderers are now built by calling them, as in `nanoplot-line()`, and a custom renderer is a dictionary with `draw`, `readings` and `axis`. (#124)

### Changes

- feat: A nanoplot renderer can draw an axis above the first body row and below the last. (#125)
- feat: Nanoplot columns size themselves from the plot width and the cell inset, and `columns-width` now includes the inset. (#125)
- feat: Add `nanoplot-value-bar`, a bar per cell coloured and labelled by its value. (#126)
- feat: Each value in a combined column lines up with the same value in the other rows, and so does the text between values. (#130)
- fix: A bold or otherwise text-styled cell keeps its decimal alignment. (#129)

## 0.1.0 (2026-10-16)

- feat: Initial release.

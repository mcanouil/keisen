# Changelog

## Unreleased

- feat: Add the `keisen` Claude Code plugin and skill, which teach coding agents to author Keisen tables against the reference pages.
- feat: `format-date` now accepts ISO 8601 strings with a UTC offset, such as `+02:00`, and shows the time as written. A time-only `datetime` now shows as hours, minutes and seconds, not as a Typst error. (#161)
- feat: `format-number`, `format-integer`, `format-percent` and `format-currency` accept `negative: "parentheses"`, so a negative value or total can show as `(1 500.25)`, as in accounts. (#162)
- feat: In a combined column, a pattern can now drop a missing value, as in `if error == [] { estimate } else [#estimate (#error)]`. The estimate in that row stays in line with the others. (#163)
- feat: `format-number`, `format-integer`, `format-percent` and `format-currency` accept `compact: true`, which writes large numbers with a unit, so 1234567 shows as `1.2M` and 2500 as `2.5K`. (#164)
- feat: `summary-rows` and `grand-summary-rows` accept `side: top`, which puts a total above the rows it adds up. (#166)
- fix: Numbers stay aligned when a table sets `table-font` or `table-font-size`, or uses `theme-compact`. They no longer wrap, overlap or leave gaps. (#153)
- fix: In a column with a bold row, the unit or exponent of a regular row sits right beside its digits. (#154)
- fix: Numeric strings, such as a CSV column, now take the colours of `data-colour`, under `columns: auto` too. A named column with no number is now an error. (#155)
- fix: In `data-colour`, NaN is a gap and takes the `missing` colour, which now accepts a hex string. An infinite value with an automatic domain, even in a column of only infinities, and a domain with an infinite or NaN edge are now clear errors. (#155)
- fix: Text on a translucent fill is now black or white according to how the fill looks over a white page, so a pale fill keeps black text. (#155)
- fix: On a table with no stub, a summary that names the first column now shows its value there. The label moves to a column of its own. (#156)
- fix: A gap in a nanoplot series, `none` or NaN, now keeps its place: the line stops there and a bar chart leaves the slot empty, so the readings after it no longer move. An infinite reading is now an error, from a custom renderer and with an explicit `domain` too, and so is a `domain` that is not two finite numbers. (#157)
- fix: A `nanoplot-line` sparkline is now drawn at its true height in a vertically aligned cell, such as with `cell-vertical-align: horizon`. (#157)
- fix: A later `table-style` now keeps the `text` settings and the `stroke` or `inset` sides of an earlier one, so a red text colour no longer drops the bold set before it. (#158)
- fix: `format-currency` now shows the number of decimal places that ISO 4217 gives each currency, so KRW has none, KWD has three and CLF has four, not two. (#159)
- fix: A cell with no format now shows a boolean as `true` or `false` and a `datetime` as an ISO 8601 date or time, not as Typst code. A duration, an array or a dictionary in such a cell is now an error, so format its column with `format()`. (#160)
- fix: In a combined column, a value that is not a number, such as `n.e.`, now sits right after the text before it, so `(  n.e.)` becomes `(n.e.)`. (#163)
- fix: Footnote marks now follow the rows as you read them, with group labels, row names and summaries included, so some tables get different numbers. (#165)
- fix: `table-stub` with `indent` but no `rowname` is now an error. Before, the indent column left the table and nothing was indented. (#171)
- fix: `display-table(spec:)` now reports an unknown key in a footnote location, in a style dictionary and in a row predicate. Before, it ignored the key, so a misspelled `columns` in a footnote location marked every column. (#173)
- fix: A footnote on a stub, stubhead, title or subtitle that the table does not have now prints with no mark, so it no longer shifts the marks of the other notes. (#174)
- fix: The marks and the line of a nanoplot now stay whole at the first, last, highest and lowest reading, where the edge of the plot cut them in half. A mark outside an explicit `domain` is no longer drawn. (#175)
- fix: A `weight` in a style now applies to the title, column labels, stubhead, spanners, row names, group labels and summary labels. So `style(text: (weight: "regular"))` turns off their bold. (#176)
- fix: Spanners and the stubhead now follow `column-labels-weight` and `column-labels-size`, and a `show strong` rule no longer changes them. A `size` in a style now wins over the size options of the title, subtitle, column labels, spanners and stubhead. (#176)
- fix: A string with an exponent, such as `"1e-05"` in a CSV column of p-values, now reads as a number in formatters, summaries and `data-colour`. Before, formatters refused it, and totals and colours left it out. (#177)
- fix: A column of numeric strings, such as a CSV column, now sits at the end edge with its header, formatted or not. Use `columns-align(start, columns: "id")` to keep identifiers at the start edge. (#177)
- fix: `nanoplot-value-bar` and the readings of a nanoplot series now accept numeric strings, which used to leave a blank cell or a gap. (#177)
- fix: When two substitutions match a summary cell, the last one now wins, as it does in a body cell. (#178)
- fix: `substitute-missing` no longer writes its replacement in a summary row under the columns that the summary doesn't cover, so those cells stay blank. (#178)
- fix: The `table-align` option is removed, because it had no visible effect, and setting it is now an error. To place a table, use `align(center, display-table(..))`. (#179)
- fix: `table-spanner` now accepts one column name as a string, such as `"price"`, as other `columns` selectors do. Before, it read the name letter by letter and reported an unknown column. (#180)
- fix: `display-table(spec:)` now reports a footnote or style location key that its part does not take, such as `rows` for `column-labels`. Before, it ignored the key. A location key set to `null` now always takes its default. (#181)
- fix: A serialised style now accepts a `stroke` for each side, such as `(bottom: "1pt")`. Before, it failed with a Typst type error. (#181)
- fix: When a value in `display-table(spec:)` has the wrong shape, such as `locations: "body"`, `styles: 1` or a stroke side `botom`, the error now names it. Before, most of these failed with a Typst error. (#181)
- fix: `display-table(spec:)` now reads alignment options written as names, such as `"header-align": "end"`, and reports a name it does not know. Before, they failed with a Typst type error. (#181)
- fix: `table-options`, a theme and a serialised spec now report a wrong value for an option that Keisen reads, such as `footnote-marks: "roman"`. Before, it printed numbers or failed with a Typst error. (#181)
- fix: A footnote that selects no cell no longer prints a second time beside a footnote with the same note and `mark`. (#182)
- fix: A `scale` that is not a number a decimal holds, or that takes a value past that range, is now a Keisen error that names the formatter. An error for a value of `auto` now ends with `got auto`. (#183)
- fix: A finite number that is too large for a decimal, or has too many digits for one, is no longer reported as not a finite number. (#183)
- fix: `format-integer` and `columns-label` now refuse a positional argument, such as a second column name or a dictionary of labels. Before, they ignored it. (#183)
- fix: A `size` in a style no longer changes a nanoplot, which now stays at the table font size, labels and axis included. A styled cell no longer overprints the next column, and its bars keep the scale of the other rows. (#184)
- fix: Titles, labels, notes and footnote marks now accept a number, as in `table-header(title: 2026)`, and so does a serialised spec. Before, most of them failed with a Typst type error. (#185)
- fix: A title, a label, a note or a mark of any other type is now an error that names the function and the argument. This includes a boolean, an array or a dictionary as the label of `table-row-group`, which used to print as Typst code. (#185)
- fix: `table-source-note(none)` and `table-footnote(none)` now draw nothing. Before, they left an empty row under the table. (#185)
- fix: With `compact: true`, a `€`, a `%` or a suffix after the number now lines up down the column. A value with no unit, such as `12.00 €`, keeps a gap where the `K` or `M` would be. (#186)
- fix: The number formatters now name an option with a wrong value, such as `grouping: "x"` or `sign: "+"`. Before, most of these failed with a Typst error, and some, such as `decimal-separator: none`, changed the number with no message. (#186)
- fix: `format-bytes` and compact numbers now accept content, such as `[,]`, or `none` as the `group-separator`. Before, they failed with a Typst error. (#186)
- fix: The undocumented `scope` and `exponent` parameters of `format-number`, and the `scope` of `format`, are gone, and setting one is now an error. `format-scientific` keeps its own `exponent`. (#186)
- fix: A summary no longer leaves out a finite number that does not fit a decimal, such as `1e30`, `1e-40` or an unrounded p-value close to zero. A column that holds one is summarised in floats, and a total past the decimal range is a float, not a Typst error. (#187)
- fix: `table-options` and themes now check the type of each value, and report a wrong one with a Keisen error that names the option. (#188)
- fix: A wrong type in an option that the table does not use, such as `stub-indent-step: "x"` with no indented row, is now an error. Before, the table compiled and ignored it. (#188)
- fix: A `style` property of the wrong type, such as `fill: "red"` or `align: "left"`, is now reported by `style` or `table-style` in a Keisen error that shows what to write. (#189)
- fix: `table-style` now refuses an unknown property, such as `fil`, which it ignored before. A `text` of `none`, or a paint and size given by position, no longer fails on a label or when two styles meet. (#189)
- fix: A nanoplot is now drawn in the text of the table and keeps only the colour of a style, also in the stub or a combined column. A weight, a font or a `show table.cell` text rule no longer reaches it, so every row of a column keeps one scale, and a bar label in a bold row is plain. (#190)
- fix: When two `format-nanoplot` calls give one column widths in `em` and `pt`, the column now fits the wider plot in either order. Before, the wider plot could overprint the next column. (#191)
- fix: `columns-width`, `columns-align`, `columns-combine` and `data-colour` now name themselves and the argument when a width, `alignment`, `hide-sources`, `palette`, `missing` or `reverse` has the wrong type. Before, most of these failed with a Typst error. (#192)
- fix: `table-spanner` now refuses a `level` of 0 or less, which used to compile. (#192)
- fix: A wrong type in `functions` of `summary-rows` or `grand-summary-rows`, or in the probability of `aggregate-quantile`, now gives a Keisen error that names the argument. A `decimal` probability now works where it needs interpolation, and NaN gives the range error. (#193)
- fix: A wrong type in these arguments is now refused even where nothing uses it, such as `(Note: none)` with `columns: ()`. (#193)
- fix: `format`, `format-cell` and `format-date` now name a wrong `function` or `pattern`, and `format`, `format-number`, `format-percent` and `format-currency` name an extra positional argument. Before, they failed with a Typst error. (#194)
- fix: A wrong `function` or `pattern` is now refused even where no cell uses it, such as with `rows: ()`. Before, the table compiled. (#194)
- fix: A ratio or relative inset, such as `cell-inset: 50%` or `inset: (y: 10%)`, is now an error. Before, it either compiled or crashed the Typst compiler. (#195)
- fix: A footnote mark on a nanoplot cell now sits beside the plot, or right after the label of a value bar, not under it. An automatic column grows by the mark, a fixed `columns-width` draws a narrower plot, and a renderer can set the mark's place with `ink-end`. (#196)
- fix: A nanoplot no longer wraps when its cell also holds a stub indent, the text of a combined column or a mark enlarged by a show rule. A column that `columns-width` does not name now grows to fit what its cells hold. (#196)
- fix: A wrong type in an argument of `format-nanoplot`, `nanoplot-line`, `nanoplot-points` or `nanoplot-bar`, such as `thickness: "x"`, is now a Keisen error that names the argument. (#197)
- fix: A wrong type in a nanoplot argument that nothing draws with, such as `height: "x"` on a column with no reading, is now an error. Before, the table compiled and ignored it. (#197)
- fix: `stroke: none` on `nanoplot-line` or `nanoplot-points` is now an error. Before, it compiled only for a column with no two adjacent readings, and drew nothing. (#197)
- fix: `height: auto` with a line, points or bar nanoplot is now a Keisen error, not a Typst one. `nanoplot-value-bar` still accepts it. (#197)
- fix: `display-table(spec:)` now checks a value as the matching function does, so a wrong type, such as a `title` of `true` or a combine `pattern` of `5`, gives a Keisen error that names the argument. Before, most of these failed with a Typst error.
- fix: `display-table(spec:)` now refuses a row group `label` that is a boolean or an array, a spanner `level` of 0 or less, and a substitution `replacement` that is a boolean, an array or a date. These used to compile.
- fix: `substitute-missing` and `substitute-zero` now refuse a `replacement` that a cell can't show as text, such as `true` or a `datetime`, even where no cell uses it. Before, `true` was printed and a date was shown.
- fix: In `display-table(spec:)`, an optional key set to `null` now takes its default everywhere, except for the `fill` and `stroke` of a style, where it means none. A `null` substitution `replacement` now shows the default dash, a `null` combine `label` shows the column name, and a `null` style `inset` no longer resets an earlier one.
- fix: The `options` of `display-table(spec:)` now accept sizes, widths, insets, fills and borders written as strings, such as `"cell-inset": "4pt"` or `"row-border": {"paint": "#08519c", "thickness": "1pt"}`. Before, a spec had no way to set them.
- fix: In the `options` of `display-table(spec:)`, `null` now keeps the theme's value for an option that has no use for it, such as `cell-inset`. For a border, a fill, the group separator, `table-font` and `table-font-size`, it still means none.
- fix: `display-table(spec:)` now refuses a text size, an inset or a stroke thickness in a unit that it can't have, such as `"50%"` or `"1fr"`, with a Keisen error that lists the units. Before, most of these failed with a Typst error.
- fix: `display-table(spec:)` now accepts a stroke `dash` written as an array, such as `["4pt", "2pt"]`, and a palette stop written as a pair, such as `["#ffffff", "0%"]`. Before, both failed with a Typst error.
- fix: `display-table(spec:)` now refuses an array as `cell-inset` or as the `inset` of a style, with a Keisen error that shows what to write. An array of Typst lengths in `cell-inset` used to work there, and `table-options` still takes one.
- docs: The README example defines its data and passes `columns:` to `cells-column-labels`, so it compiles as written. (#150)
- docs: Each function now has a section in the reference, with its signature and rendered examples. (#167, #168, #169, #170)

## 0.3.0 (2026-12-10)

- feat: `columns-combine` accepts `align: false`. A pattern that converts its values, such as `float(value.text)`, can then run while the other columns stay aligned. (#136)
- feat: A format that names the group column of `table-stub` now formats the group labels. A format with a `rows` selector, or a `format-cell` or `format-nanoplot` format, on a column that only groups the rows is now an error. (#143)
- feat: A substitution that names the group column of `table-stub` with `rows: auto` now replaces a matching group label and wins over a format. A `rows` selector on a column that only groups the rows is now an error. (#143)
- fix: A sign or a leading currency symbol stays beside its digits. A signed number no longer opens a gap in a column of wider integers. (#135)
- fix: A style on `cells-column-spanners()` fills the whole spanner row. That includes the empty cells beside the spanners and the cell over the stub. (#141)
- fix: A nanoplot with a fixed domain on a table with no rows no longer draws a lone axis above the empty body. (#146)
- fix: A combined value wrapped in an element that adds space, such as `box` or `pad`, no longer splits the column out of line. The cell keeps the pattern's own layout. (#147)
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

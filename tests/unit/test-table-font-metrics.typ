// The table font reaches the decimal boxes: a table that sets its font by
// option is as wide as the same table inside a `text` call.

#import "/lib.typ": *

#let build(..options, theme: theme-default()) = display-table(
  (
    estimate: (1234.5, 2.25),
    low: (1.25, -100.125),
    high: (10.5, 3.5),
  ),
  format-number(("estimate", "low", "high"), decimals: 2),
  columns-combine("interval", ("low", "high"), (low, high) => [(#low, #high)]),
  table-style(style(text: (weight: "bold")), locations: cells-body(rows: 0)),
  table-options(..options),
  theme: theme,
)

#let mono = "DejaVu Sans Mono"

#let cases = (
  "smaller relative size": (
    build(table-font-size: 0.7em),
    text(size: 0.7em, build()),
  ),
  "larger relative size": (
    build(table-font-size: 1.3em),
    text(size: 1.3em, build()),
  ),
  "absolute size": (build(table-font-size: 8pt), text(size: 8pt, build())),
  "font": (build(table-font: mono), text(font: mono, build())),
  "font and size": (
    build(table-font: mono, table-font-size: 1.3em),
    text(font: mono, size: 1.3em, build()),
  ),
  "theme-compact": (
    build(theme: theme-compact()),
    text(size: 0.9em, build(theme: theme-compact(), table-font-size: none)),
  ),
)

#context for (name, (by-option, by-text)) in cases {
  assert.eq(measure(by-option).width, measure(by-text).width, message: name)
}

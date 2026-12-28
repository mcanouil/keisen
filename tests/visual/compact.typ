#import "/lib.typ": *

#set page(width: auto, height: auto, margin: 0.5cm)
#set text(font: "Libertinus Serif", size: 10pt)

// Values of different sizes, each with its own unit. The digits and the decimal
// marks stay aligned, with and without a unit, and in parentheses.
#display-table(
  (
    item: ("Revenue", "Returns", "Fees", "Rounding"),
    units: (1234567, -2500, 12, 999950),
    value: (1234567.0, -2500.0, 12.0, 0.5),
    estimate: (1234567, -2500, 12, 999950),
    error: (2500, 12, 1.5, 45000),
  ),
  table-stub(rowname: "item"),
  columns-label(units: [Units], value: [Value], estimate: [Estimate]),
  format-integer("units", compact: true, negative: "parentheses"),
  format-currency("value", compact: true, position: end, negative: "parentheses"),
  format-number(("estimate", "error"), compact: true, negative: "parentheses"),
  columns-combine("estimate", ("estimate", "error"), (estimate, error) => [#estimate ± #error]),
)

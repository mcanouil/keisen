#import "/lib.typ": *

#set page(width: auto, height: auto, margin: 0.5cm)
#set text(font: "Libertinus Serif", size: 10pt)

// Negative numbers in parentheses, in the body and in the grand total. The
// digits and the decimal marks stay aligned with the positive rows.
#display-table(
  (
    item: ("Sales", "Returns", "Costs"),
    amount: (329.00, -1500.25, 0),
    change: (0.052, -0.15, 0.004),
    price: (12.50, -1304.25, 7.00),
    trailing: (12.50, -1304.25, 7.00),
  ),
  table-stub(rowname: "item"),
  format-number("amount", negative: "parentheses"),
  format-percent("change", negative: "parentheses"),
  format-currency("price", negative: "parentheses"),
  format-currency("trailing", position: end, negative: "parentheses"),
  grand-summary-rows(functions: (Total: aggregate-sum)),
)

#v(1em)

// In a combined column, the text after a value starts after the room for `)`.
#display-table(
  (
    item: ("A", "B"),
    estimate: (1.25, -0.40),
    error: (0.10, 0.05),
  ),
  table-stub(rowname: "item"),
  format-number(("estimate", "error"), negative: "parentheses"),
  columns-combine("estimate", ("estimate", "error"), (estimate, error) => [#estimate ± #error]),
)

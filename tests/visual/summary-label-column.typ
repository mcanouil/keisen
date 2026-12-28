// Totals on a table with no stub. A summary that names the first column gets its
// label in a column of its own, so the total of the first column has room.

#import "/lib.typ": *

#set page(width: auto, height: auto, margin: 0.5cm)
#set text(font: "Libertinus Serif", size: 10pt)

#let ruler = (domain: none, width: none, side: none) => {
  let label = (domain.at(0), domain.at(1)).map(bound => str(calc.round(bound, digits: 1))).join("  to  ")
  box(width: width, text(size: 0.7em, label))
}

#display-table(
  (
    units: (12, 15, 9, 11),
    price: (1.5, 2.25, 3, 4.75),
    trend: ((1.0, 1.2, 1.1, 1.4), (2.0, 1.8, 1.6, 1.5), (1.5, 1.6, 1.5, 1.7), (1.0, 1.1, 1.3, 1.2)),
  ),
  table-row-group([North], (0, 1)),
  table-row-group([South], (2, 3)),
  table-spanner([Sales], ("units", "price")),
  columns-label(units: [Units], price: [Price], trend: [Trend]),
  format-number("price", decimals: 2),
  format-nanoplot("trend", plot: nanoplot-line() + (axis: ruler)),
  summary-rows(functions: (Subtotal: aggregate-sum), columns: ("units", "price")),
  grand-summary-rows(functions: (Total: aggregate-sum), columns: ("units", "price")),
  // The label cell alone, then the total of the first column alone.
  table-footnote([Before returns.], locations: cells-grand-summary(columns: none)),
  table-style(style(text: (fill: rgb("#08519c"))), locations: cells-grand-summary(columns: "units")),
  table-options(row-striping: true),
)

#v(1em)

// With `columns: auto` the label stays in the first column. The years are not
// added up, and the table gains no column.
#display-table(
  (year: (2024, 2025, 2026), units: (1250, 860, 430)),
  columns-label(year: [Year], units: [Units]),
  grand-summary-rows(functions: (Total: aggregate-sum)),
)

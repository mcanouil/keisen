#import "/lib.typ": *

#set page(width: auto, height: auto, margin: 0.5cm)
#set text(font: "Libertinus Serif", size: 10pt)

#let sales = (
  region: ("North", "North", "South", "South"),
  city: ("Lille", "Rouen", "Nice", "Toulon"),
  units: (1250, 860, 430, 610),
  price: (12.5, 11, 13.2, 12),
)

// Each group total above its rows with a mean below, and a grand total on top
// with a mark.
#display-table(
  sales,
  table-stub(rowname: "city", group: "region"),
  format-number("price", decimals: 2),
  summary-rows(functions: (Total: aggregate-sum), columns: "units", side: top),
  summary-rows(functions: (Mean: aggregate-mean), columns: "price", format: format-number("price", decimals: 2)),
  grand-summary-rows(functions: ("All regions": aggregate-sum), columns: "units", side: top),
  table-footnote([Units sold in the year.], locations: cells-grand-summary(columns: "units")),
)

#v(1em)

// The same with no stub: each summary names the first column, so the labels take
// a column of their own.
#display-table(
  sales,
  table-stub(group: "region"),
  columns-hide("city"),
  columns-move("units", before: "price"),
  format-number("price", decimals: 2),
  summary-rows(functions: (Total: aggregate-sum), columns: "units", side: top),
  summary-rows(functions: (Mean: aggregate-mean), columns: "price", format: format-number("price", decimals: 2)),
  grand-summary-rows(functions: ("All regions": aggregate-sum), columns: "units", side: top),
  table-footnote([Units sold in the year.], locations: cells-grand-summary(columns: "units")),
)

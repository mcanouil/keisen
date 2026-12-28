#import "/lib.typ": *

#set page(width: auto, height: auto, margin: 0.5cm)
#set text(font: "Libertinus Serif", size: 10pt)

// The summary names the first column, so its label gets a column of its own.
#display-table(
  (units: (10, 20, 30), price: (1, 2, 3)),
  grand-summary-rows(functions: (Total: aggregate-sum), columns: ("units", "price")),
)

#v(1em)

// With `columns: auto`, the label stays in the first column.
#display-table(
  (year: (2024, 2025, 2026), units: (1250, 860, 430)),
  grand-summary-rows(functions: (Total: aggregate-sum)),
)

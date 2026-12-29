// Footnote marks on number cells. A column that is not start-aligned keeps room
// for its widest mark, so its values line up whichever cells carry one.

#import "/lib.typ": *

#set page(width: auto, height: auto, margin: 0.5cm)
#set text(font: "Libertinus Serif", size: 10pt)

#display-table(
  (
    site: ("Leeds", "York", "Hull", "Bath"),
    visits: (12250, 860, 4300, 975),
    change: (4.5, -12.25, 0.75, 3),
    revenue: (18750.5, 912.25, 21500, 3150.75),
    share: (48, 12, 31, 9),
  ),
  table-header(title: [Visits by site]),
  table-stub(rowname: "site"),
  columns-label(visits: [Visits], change: [Change], revenue: [Revenue], share: [Share]),
  format-integer("visits"),
  format-number("change", decimals: 2, negative: "parentheses"),
  format-currency("revenue", position: end),
  format-percent("share", scale: 1, decimals: 0),
  grand-summary-rows(functions: (Total: aggregate-sum), columns: ("visits", "revenue")),
  table-footnote([Estimated.], locations: (
    cells-body(columns: ("visits", "change"), rows: 1),
    cells-body(columns: "share", rows: 0),
    cells-grand-summary(columns: "revenue"),
  )),
  table-footnote([Revised.], locations: (
    cells-body(columns: "visits", rows: 1),
    cells-body(columns: "revenue", rows: 2),
    cells-column-labels(columns: "share"),
  )),
  theme: theme-booktabs(),
)

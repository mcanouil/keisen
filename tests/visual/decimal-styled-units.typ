// A bold row beside regular ones, in columns that carry a unit or an exponent:
// the regular rows show no gap before the unit, and their units line up.

#import "/lib.typ": *

#set page(width: auto, height: auto, margin: 0.5cm)
#set text(font: "Libertinus Serif", size: 10pt)

#display-table(
  (
    term: ("Alpha", "Beta", "Gamma", "Total"),
    share: (0.1225, 0.035, 0.084, 0.2415),
    count: (12250, 350000, 8400, 370650),
  ),
  table-stub(rowname: "term"),
  format-percent("share", decimals: 2, space: false),
  format-scientific("count", decimals: 2),
  table-style(
    style(text: (weight: "bold")),
    locations: cells-body(columns: ("share", "count"), rows: row => row.term == "Total"),
  ),
  theme: theme-booktabs(),
)

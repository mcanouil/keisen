// expect: table-spanner: level must be a whole number from 1
// expect: got 0.
// expect: Level 1 sits directly above the column labels, and higher levels stack above it.
#import "../../lib.typ": *
#set page(width: auto, height: auto, margin: 0.5cm)
#display-table(
  (units: (1, 2), price: (1.5, 2.5)),
  table-spanner([Figures], ("units", "price"), level: 0),
)

// A level of 0 used to render with no message.
// expect: table-spanner: level must be a whole number from 1
// expect: got 0.
// expect: Level 1 sits directly above the column labels, and higher levels stack above it.
#import "../../lib.typ": *

#display-table(spec: (
  kind: "display-table",
  data: ((name: "Bolt", units: 1, price: 2),),
  spanners: ((label: "Metrics", columns: ("units", "price"), level: 0),),
))

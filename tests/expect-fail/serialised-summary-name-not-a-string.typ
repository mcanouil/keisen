// An aggregation is named by a string.
// expect: grand-summary-rows: name must be a string
// expect: got 5.
// expect: Name the built-in: (name: "aggregate-sum", ..).
#import "../../lib.typ": *

#display-table(spec: (
  kind: "display-table",
  data: ((name: "Bolt", units: 1, price: 2),),
  "grand-summaries": ((name: 5, columns: "units"),),
))

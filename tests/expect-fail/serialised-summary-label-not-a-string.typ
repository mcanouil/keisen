// The label of a summary is the key of its function, so it is a string.
// expect: grand-summary-rows: label must be a string
// expect: got 5.
// expect: Write "Total".
#import "../../lib.typ": *

#display-table(spec: (
  kind: "display-table",
  data: ((name: "Bolt", units: 1, price: 2),),
  "grand-summaries": ((name: "aggregate-sum", label: 5, columns: "units"),),
))

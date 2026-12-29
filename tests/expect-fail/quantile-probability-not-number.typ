// The type is checked at the call, so a table that never runs the aggregation
// still refuses it.
// expect: aggregate-quantile: probability must be a number
// expect: got "half"
#import "../../lib.typ": *
#set page(width: auto, height: auto, margin: 0.5cm)
#display-table(
  (units: (5, 3)),
  grand-summary-rows(functions: (Q: aggregate-quantile("half")), columns: ()),
)

// An array of functions has no labels for its rows.
// expect: grand-summary-rows: functions must be a dictionary of labels to functions
// expect: got (aggregate-sum,).
// expect: Write (Total: aggregate-sum).
#import "../../lib.typ": *
#set page(width: auto, height: auto, margin: 0.5cm)
#display-table(
  (units: (5, 3)),
  grand-summary-rows(functions: (aggregate-sum,)),
)

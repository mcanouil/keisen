// A summary sits above or below the rows it covers, and nowhere else.
// expect: grand-summary-rows: side must be one of top, bottom
// expect: got left
#import "../../lib.typ": *
#set page(width: auto, height: auto, margin: 0.5cm)
#display-table(
  (units: (1, 2)),
  grand-summary-rows(functions: (Total: aggregate-sum), side: left),
)

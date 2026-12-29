// NaN is a float that no comparison accepts, so it takes the range message.
// expect: aggregate-quantile: probability must lie between 0 and 1
// expect: got float.nan
#import "../../lib.typ": *
#set page(width: auto, height: auto, margin: 0.5cm)
#display-table(
  (units: (5, 3)),
  grand-summary-rows(functions: (Q: aggregate-quantile(float.nan)), columns: "units"),
)

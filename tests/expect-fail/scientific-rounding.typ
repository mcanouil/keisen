// The error names the formatter that the caller wrote.
// expect: format-scientific: rounding must be one of "half-up", "half-even", auto
// expect: got "up"

#import "../../lib.typ": *

#set page(width: auto, height: auto, margin: 0.5cm)

#display-table(
  (units: (1234567,)),
  format-scientific("units", rounding: "up"),
)

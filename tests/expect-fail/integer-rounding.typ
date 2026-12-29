// The error names the formatter that the caller wrote.
// expect: format-integer: rounding must be one of "half-up", "half-even", auto
// expect: got "up"

#import "../../lib.typ": *

#set page(width: auto, height: auto, margin: 0.5cm)

#display-table(
  (units: (1234.5,)),
  format-integer("units", rounding: "up"),
)

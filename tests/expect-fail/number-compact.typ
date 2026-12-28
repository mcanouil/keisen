// `compact` is a switch, not the name of a unit.
// expect: format-integer: compact must be a boolean
// expect: got "M"

#import "../../lib.typ": *

#set page(width: auto, height: auto, margin: 0.5cm)

#display-table(
  (units: (1500000,)),
  format-integer("units", compact: "M"),
)

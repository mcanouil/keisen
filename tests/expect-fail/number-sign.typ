// `sign` is a switch, not the sign to write.
// expect: format-number: sign must be a boolean
// expect: got "+"

#import "../../lib.typ": *

#set page(width: auto, height: auto, margin: 0.5cm)

#display-table(
  (units: (1234,)),
  format-number("units", sign: "+"),
)

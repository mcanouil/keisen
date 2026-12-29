// `sign` is a switch in scientific notation too.
// expect: format-scientific: sign must be a boolean
// expect: got "+"

#import "../../lib.typ": *

#set page(width: auto, height: auto, margin: 0.5cm)

#display-table(
  (units: (1234567,)),
  format-scientific("units", sign: "+"),
)

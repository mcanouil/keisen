// `sign` is a switch in a byte size too.
// expect: format-bytes: sign must be a boolean
// expect: got none

#import "../../lib.typ": *

#set page(width: auto, height: auto, margin: 0.5cm)

#display-table(
  (units: (1234567,)),
  format-bytes("units", sign: none),
)

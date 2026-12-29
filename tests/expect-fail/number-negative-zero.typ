// `negative-zero` is a switch. The value here does not round to zero, so the option is
// checked before a value reads it.
// expect: format-number: negative-zero must be a boolean
// expect: got "keep"

#import "../../lib.typ": *

#set page(width: auto, height: auto, margin: 0.5cm)

#display-table(
  (units: (1234,)),
  format-number("units", negative-zero: "keep"),
)

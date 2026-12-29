// A number with no decimal mark reads as a different number, so `none` is refused.
// expect: format-number: decimal-separator must be a string, a symbol, content or auto
// expect: got none

#import "../../lib.typ": *

#set page(width: auto, height: auto, margin: 0.5cm)

#display-table(
  (units: (12.5,)),
  format-number("units", decimal-separator: none),
)

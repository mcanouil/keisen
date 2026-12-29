// A suffix is text, and a number is not.
// expect: format-number: suffix must be a string, a symbol, content or none
// expect: got 5

#import "../../lib.typ": *

#set page(width: auto, height: auto, margin: 0.5cm)

#display-table(
  (units: (1234,)),
  format-number("units", suffix: 5),
)

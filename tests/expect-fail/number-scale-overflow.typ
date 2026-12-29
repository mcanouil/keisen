// The value and the scale each fit a decimal, and their product does not.
// expect: format-number: value times scale 100 is larger than a decimal holds
// expect: got 7e27.
// expect: Use a smaller scale, or format() for this value.

#import "../../lib.typ": *

#set page(width: auto, height: auto, margin: 0.5cm)

#display-table(
  (n: (7e27,)),
  format-number("n", scale: 100),
)

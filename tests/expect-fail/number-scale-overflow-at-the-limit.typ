// The largest decimal halved rounds up, so a check that allows the
// quotient itself lets the product past the range.
// expect: format-number: value times scale 2 is larger than a decimal holds
// expect: got decimal("39614081257132168796771975168").
// expect: Use a smaller scale, or format() for this value.

#import "../../lib.typ": *

#set page(width: auto, height: auto, margin: 0.5cm)

#display-table(
  (n: (decimal("39614081257132168796771975168"),)),
  format-number("n", scale: 2),
)

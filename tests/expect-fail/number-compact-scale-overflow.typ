// A compact number is scaled before its unit is chosen, on a path of its own.
// expect: format-integer: value times scale 100 is larger than a decimal holds
// expect: got 7e27.
// expect: Use a smaller scale, or format() for this value.

#import "../../lib.typ": *

#set page(width: auto, height: auto, margin: 0.5cm)

#display-table(
  (n: (7e27,)),
  format-integer("n", scale: 100, compact: true),
)

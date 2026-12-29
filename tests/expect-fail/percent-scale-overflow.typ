// The default scale of a percentage is 100.
// expect: format-percent: value times scale 100 is larger than a decimal holds
// expect: got "7000000000000000000000000000".
// expect: Use a smaller scale, or format() for this value.

#import "../../lib.typ": *

#set page(width: auto, height: auto, margin: 0.5cm)

#display-table(
  (n: ("7000000000000000000000000000",)),
  format-percent("n"),
)

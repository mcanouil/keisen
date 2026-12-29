// A finite value past what a decimal holds is not an infinite one.
// expect: format-bytes: value is larger than a decimal holds
// expect: got 7.8e28.
// expect: Use format-scientific, or format() for this value.

#import "../../lib.typ": *

#set page(width: auto, height: auto, margin: 0.5cm)

#display-table(
  (n: (7.8e28,)),
  format-bytes("n"),
)

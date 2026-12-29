// A decimal does not hold 1e-40, so the string is refused as the float is.
// expect: format-number: value has more digits than a decimal holds
// expect: got "1e-40".
// expect: Use format-scientific, or format() for this value.

#import "../../lib.typ": *

#set page(width: auto, height: auto, margin: 0.5cm)

#display-table(
  (p: ("0.04", "1e-40")),
  format-number("p"),
)

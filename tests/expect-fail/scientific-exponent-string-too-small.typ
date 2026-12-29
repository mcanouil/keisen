// A float reads 1e-400 as zero, and a value that is not zero must not show as
// zero.
// expect: format-scientific: value has more digits than a decimal holds
// expect: got "1e-400".
// expect: Use format() for this value.

#import "../../lib.typ": *

#set page(width: auto, height: auto, margin: 0.5cm)

#display-table(
  (p: ("1e-40", "1e-400")),
  format-scientific("p"),
)

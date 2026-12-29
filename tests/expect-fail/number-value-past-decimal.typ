// The compact path leaves a value it cannot read to the same check.
// expect: format-integer: value is larger than a decimal holds
// expect: got "-1e30".
// expect: Use format-scientific, or format() for this value.

#import "../../lib.typ": *

#set page(width: auto, height: auto, margin: 0.5cm)

#display-table(
  (n: ("-1e30",)),
  format-integer("n", compact: true),
)

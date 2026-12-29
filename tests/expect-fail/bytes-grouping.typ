// `format-bytes` checks its options as `format-number` does.
// expect: format-bytes: grouping must be an integer or none
// expect: got "x"

#import "../../lib.typ": *

#set page(width: auto, height: auto, margin: 0.5cm)

#display-table(
  (units: (1234567,)),
  format-bytes("units", grouping: "x"),
)

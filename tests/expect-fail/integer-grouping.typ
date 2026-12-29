// An option that `format-integer` passes on is reported under the name the caller wrote.
// expect: format-integer: grouping must be an integer or none
// expect: got 2.5

#import "../../lib.typ": *

#set page(width: auto, height: auto, margin: 0.5cm)

#display-table(
  (units: (1234567,)),
  format-integer("units", grouping: 2.5),
)

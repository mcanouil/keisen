// `grouping` counts the digits of a group. A separator or a unit is not a count.
// expect: format-number: grouping must be an integer or none
// expect: got "x"

#import "../../lib.typ": *

#set page(width: auto, height: auto, margin: 0.5cm)

#display-table(
  (units: (1234567,)),
  format-number("units", grouping: "x"),
)

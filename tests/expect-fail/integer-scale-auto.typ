// expect: format-integer: scale must be a number within the range of a decimal
// expect: got auto.
// expect: Write a number such as scale: 100.

#import "../../lib.typ": *

#set page(width: auto, height: auto, margin: 0.5cm)

#display-table(
  (n: (1,)),
  format-integer("n", scale: auto),
)

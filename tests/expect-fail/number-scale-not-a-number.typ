// expect: format-number: scale must be a number within the range of a decimal
// expect: got "x".
// expect: Write a number such as scale: 100.

#import "../../lib.typ": *

#set page(width: auto, height: auto, margin: 0.5cm)

#display-table(
  (n: (1,)),
  format-number("n", scale: "x"),
)

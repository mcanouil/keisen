// The function is called once per cell, so a wrong one fails where it is written.
// expect: format: function must be a function
// expect: got 5.
// expect: Write value => [#value].

#import "../../lib.typ": *

#set page(width: auto, height: auto, margin: 0.5cm)

#display-table(
  (n: (1,), m: (2,)),
  format("n", 5),
)

// An extra positional argument, such as a second column name.
// expect: format: takes one column selector and one function
// expect: got (..) => ...
// expect: Name several columns as an array, such as ("units", "stock").

#import "../../lib.typ": *

#set page(width: auto, height: auto, margin: 0.5cm)

#display-table(
  (n: (1,), m: (2,)),
  format("n", "m", value => [#value]),
)

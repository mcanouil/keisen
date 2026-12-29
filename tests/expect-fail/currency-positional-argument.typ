// An extra positional argument, such as a second column name.
// expect: format-currency: takes one column selector
// expect: got "m".
// expect: Name several columns as an array, such as ("units", "stock").

#import "../../lib.typ": *

#set page(width: auto, height: auto, margin: 0.5cm)

#display-table(
  (n: (1,), m: (2,)),
  format-currency("n", "m"),
)

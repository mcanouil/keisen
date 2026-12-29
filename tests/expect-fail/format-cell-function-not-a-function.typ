// A cell formatter is handed the row, so it has to be a function.
// expect: format-cell: function must be a function
// expect: got "x".
// expect: Write row => [#row.units].

#import "../../lib.typ": *

#set page(width: auto, height: auto, margin: 0.5cm)

#display-table(
  (n: (1,), m: (2,)),
  format-cell("n", "x"),
)

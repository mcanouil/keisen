// A group separator is text, or `none` for no separator.
// expect: format-number: group-separator must be a string, a symbol, content, none or auto
// expect: got 5

#import "../../lib.typ": *

#set page(width: auto, height: auto, margin: 0.5cm)

#display-table(
  (units: (1234567,)),
  format-number("units", group-separator: 5),
)

// What an infinity shows as is text. The option is checked with no infinity in the
// column.
// expect: format-number: infinity must be a string, a symbol, content or none
// expect: got 5

#import "../../lib.typ": *

#set page(width: auto, height: auto, margin: 0.5cm)

#display-table(
  (units: (1234,)),
  format-number("units", infinity: 5),
)

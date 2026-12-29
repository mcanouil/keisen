// A prefix with the symbol at the end is an option that `format-currency` passes on.
// expect: format-currency: prefix must be a string, a symbol, content or none
// expect: got 5

#import "../../lib.typ": *

#set page(width: auto, height: auto, margin: 0.5cm)

#display-table(
  (units: (1234,)),
  format-currency("units", position: end, prefix: 5),
)

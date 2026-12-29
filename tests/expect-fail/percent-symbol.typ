// The symbol is text, and a number is not.
// expect: format-percent: symbol must be a string, a symbol, content or none
// expect: got 5

#import "../../lib.typ": *

#set page(width: auto, height: auto, margin: 0.5cm)

#display-table(
  (units: (0.5,)),
  format-percent("units", symbol: 5),
)

// The symbol is text, or `auto` for the symbol of the currency.
// expect: format-currency: symbol must be a string, a symbol, content, none or auto
// expect: got 5

#import "../../lib.typ": *

#set page(width: auto, height: auto, margin: 0.5cm)

#display-table(
  (units: (1234,)),
  format-currency("units", symbol: 5),
)

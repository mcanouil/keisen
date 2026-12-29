// `space` is a switch, or `auto` to follow the place of the symbol.
// expect: format-currency: space must be a boolean or auto
// expect: got " "

#import "../../lib.typ": *

#set page(width: auto, height: auto, margin: 0.5cm)

#display-table(
  (units: (1234,)),
  format-currency("units", space: " "),
)

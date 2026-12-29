// expect: data-colour: missing must be a colour, a hex string or none
// expect: got 5.
// expect: Write gray or "#cccccc".
// Every cell holds a number, so nothing read the value.
#import "../../lib.typ": *
#set page(width: auto, height: auto, margin: 0.5cm)
#display-table(
  (units: (1, 2), price: (1.5, 2.5)),
  data-colour((white, red), missing: 5),
)

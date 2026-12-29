// expect: data-colour: reverse must be true or false
// expect: got "yes"
// The rows selector matches no row, so nothing read the value.
#import "../../lib.typ": *
#set page(width: auto, height: auto, margin: 0.5cm)
#display-table(
  (units: (1, 2), price: (1.5, 2.5)),
  data-colour((red, blue), rows: (), reverse: "yes"),
)

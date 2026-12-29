// expect: data-colour: each palette item must be a colour or a hex string
// expect: got 1.
// expect: Write red, "#08519c" or (white, red).
#import "../../lib.typ": *
#set page(width: auto, height: auto, margin: 0.5cm)
#display-table(
  (units: (1, 2), price: (1.5, 2.5)),
  data-colour((1, 2)),
)

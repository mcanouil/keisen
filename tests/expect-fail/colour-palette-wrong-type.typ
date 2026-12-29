// expect: data-colour: palette must be a colour, a hex string or an array of them
// expect: got 5.
// expect: Write red, "#08519c" or (white, red).
#import "../../lib.typ": *
#set page(width: auto, height: auto, margin: 0.5cm)
#display-table(
  (units: (1, 2), price: (1.5, 2.5)),
  data-colour(5),
)

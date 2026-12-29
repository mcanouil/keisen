// expect: data-colour: palette must be a colour, a hex string or an array of them
// expect: got gradient.linear((oklab(100%, 0, 0), 0%), (oklab(65.95%, 0.2, 0.108), 100%)).
// expect: Write red, "#08519c" or (white, red).
#import "../../lib.typ": *
#set page(width: auto, height: auto, margin: 0.5cm)
#display-table(
  (units: (1, 2), price: (1.5, 2.5)),
  data-colour(gradient.linear(white, red)),
)

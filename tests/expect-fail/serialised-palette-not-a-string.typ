// A palette that is one number is refused by the constructor.
// expect: data-colour: palette must be a colour, a hex string or an array of them
// expect: got 5.
// expect: Write red, "#08519c" or (white, red).
#import "../../lib.typ": *

#display-table(spec: (
  kind: "display-table",
  data: ((name: "Bolt", units: 1, price: 2),),
  colours: ((palette: 5, columns: "units"),),
))

// A bare number is refused, as the thickness of a stroke is.
// expect: display-table: a thickness for row-border needs a unit
// expect: got 1.
// expect: Write it as a string, for example "2cm" or "0.5em".
#import "../../lib.typ": *

#display-table(spec: (
  kind: "display-table",
  data: ((name: "Bolt", units: 1, price: 2),),
  options: ("row-border": 1),
))

// A stroke of true is refused by the constructor of the style.
// expect: table-style: stroke must be a stroke, a length, a colour, a gradient, a tiling, a dictionary or none
// expect: got true.
// expect: Write stroke: 1pt + black.
#import "../../lib.typ": *

#display-table(spec: (
  kind: "display-table",
  data: ((name: "Bolt", units: 1, price: 2),),
  styles: ((style: (stroke: true), columns: "units"),),
))

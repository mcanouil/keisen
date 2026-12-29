// A percentage is refused in the cell inset option, as it is in a style.
// expect: display-table: cell-inset must be a length, since a ratio can crash the Typst compiler
// expect: got 50%.
// expect: Write 0.5em or (x: 0.5em).
#import "../../lib.typ": *

#display-table(spec: (
  kind: "display-table",
  data: ((name: "Bolt", units: 1, price: 2),),
  options: ("cell-inset": (y: "50%")),
))

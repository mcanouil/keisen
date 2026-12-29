// An alignment that is not a string is refused by the constructor.
// expect: columns-align: alignment must be an alignment or auto
// expect: got 5.
// expect: Write left, center or right.
#import "../../lib.typ": *

#display-table(spec: (
  kind: "display-table",
  data: ((name: "Bolt", units: 1, price: 2),),
  alignments: ((alignment: 5, columns: "units"),),
))

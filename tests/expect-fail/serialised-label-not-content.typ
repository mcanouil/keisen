// A column label of true is refused by the constructor of the labels.
// expect: columns-label: the label of units must be content, a string, a symbol, a number or none
// expect: got true.
// expect: Write [text] or "text".
#import "../../lib.typ": *

#display-table(spec: (
  kind: "display-table",
  data: ((name: "Bolt", units: 1, price: 2),),
  labels: (units: true),
))

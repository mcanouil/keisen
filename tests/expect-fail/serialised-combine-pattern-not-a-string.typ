// The pattern is read as a template before the constructor runs.
// expect: columns-combine: pattern must be a string
// expect: got 5.
// expect: Write "{1} ({2})", numbering the sources from one.
#import "../../lib.typ": *

#display-table(spec: (
  kind: "display-table",
  data: ((name: "Bolt", units: 1, price: 2),),
  combines: ((into: "both", from: ("units", "price"), pattern: 5),),
))

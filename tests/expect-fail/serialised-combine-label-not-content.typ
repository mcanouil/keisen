// A combined column takes the same labels as any other column.
// expect: columns-combine: label must be content, a string, a symbol, a number, none or auto
// expect: got true.
// expect: Write [text] or "text".
#import "../../lib.typ": *

#display-table(spec: (
  kind: "display-table",
  data: ((name: "Bolt", units: 1, price: 2),),
  combines: ((into: "both", from: ("units", "price"), pattern: "{1} {2}", label: true),),
))

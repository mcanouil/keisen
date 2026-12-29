// A group label written as a list used to print as Typst code.
// expect: table-row-group: label must be content, a string, a symbol, a number or none
// expect: got ("Bolts", "Nuts").
// expect: Write [text] or "text".
#import "../../lib.typ": *

#display-table(spec: (
  kind: "display-table",
  data: ((name: "Bolt", units: 1, price: 2),),
  "row-groups": ((label: ("Bolts", "Nuts"), rows: 0),),
))

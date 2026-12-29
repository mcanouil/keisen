// A group label of true used to print as text with no message.
// expect: table-row-group: label must be content, a string, a symbol, a number or none
// expect: got true.
// expect: Write [text] or "text".
#import "../../lib.typ": *

#display-table(spec: (
  kind: "display-table",
  data: ((name: "Bolt", units: 1, price: 2),),
  "row-groups": ((label: true, rows: 0),),
))

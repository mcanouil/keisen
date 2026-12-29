// A source note of true is refused by its constructor.
// expect: table-source-note: note must be content, a string, a symbol, a number or none
// expect: got true.
// expect: Write [text] or "text".
#import "../../lib.typ": *

#display-table(spec: (
  kind: "display-table",
  data: ((name: "Bolt", units: 1, price: 2),),
  "source-notes": (true,),
))

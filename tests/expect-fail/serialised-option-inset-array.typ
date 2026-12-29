// A spec has no form for one inset per column.
// expect: display-table: cell-inset must be a length or a dictionary of sides
// expect: got ("4pt",).
// expect: Write "4pt" or (x: "4pt"), in braces in JSON.
#import "../../lib.typ": *

#display-table(spec: (
  kind: "display-table",
  data: ((name: "Bolt", units: 1, price: 2),),
  options: ("cell-inset": ("4pt",)),
))

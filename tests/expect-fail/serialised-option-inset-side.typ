// An unknown side is reported with the sides that Typst has.
// expect: display-table: cell-inset has an unknown key lft
// expect: Known keys: left, right, top, bottom, x, y, rest.
#import "../../lib.typ": *

#display-table(spec: (
  kind: "display-table",
  data: ((name: "Bolt", units: 1, price: 2),),
  options: ("cell-inset": (lft: "4pt")),
))

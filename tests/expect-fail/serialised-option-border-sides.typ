// A border option is one rule, so it takes no sides.
// expect: display-table: table-border-top has an unknown key bottom
// expect: Known keys: paint, thickness, cap, join, dash, miter-limit.
#import "../../lib.typ": *

#display-table(spec: (
  kind: "display-table",
  data: ((name: "Bolt", units: 1, price: 2),),
  options: ("table-border-top": (bottom: "1pt")),
))

// A replacement is refused where it is written, also when no cell uses it.
// expect: substitute-zero: replacement must be content, a string, a symbol, a number or none
// expect: got ("n", "a").
// expect: Write [text] or "text".
#import "../../lib.typ": *

#display-table(spec: (
  kind: "display-table",
  data: ((name: "Bolt", units: 1, price: 2),),
  substitutions: ((test: "zero", columns: "units", replacement: ("n", "a")),),
))

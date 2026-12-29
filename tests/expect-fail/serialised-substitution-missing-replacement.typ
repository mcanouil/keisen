// A replacement is refused where it is written, also when no cell uses it.
// expect: substitute-missing: replacement must be content, a string, a symbol, a number or none
// expect: got true.
// expect: Write [text] or "text".
#import "../../lib.typ": *

#display-table(spec: (
  kind: "display-table",
  data: ((name: "Bolt", units: 1, price: 2),),
  substitutions: ((columns: "units", replacement: true),),
))

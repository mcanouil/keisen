// A width that is neither a string nor a number is refused by the constructor.
// expect: columns-width: the width of units must be a length, a ratio, a fraction or auto
// expect: got true.
// expect: Write 2cm, 20% or 1fr.
#import "../../lib.typ": *

#display-table(spec: (
  kind: "display-table",
  data: ((name: "Bolt", units: 1, price: 2),),
  widths: (units: true),
))

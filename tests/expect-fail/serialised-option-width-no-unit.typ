// A bare number is refused, as a column width is.
// expect: display-table: a width for table-width needs a unit
// expect: got 12.
// expect: Write it as a string, for example "2cm" or "100%".
#import "../../lib.typ": *

#display-table(spec: (
  kind: "display-table",
  data: ((name: "Bolt", units: 1, price: 2),),
  options: ("table-width": 12),
))

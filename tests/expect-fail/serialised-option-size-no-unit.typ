// JSON has no length type, so a size is a string with a unit.
// expect: display-table: a length for header-title-size needs a unit
// expect: got 14.
// expect: Write it as a string, for example "2cm" or "0.5em".
#import "../../lib.typ": *

#display-table(spec: (
  kind: "display-table",
  data: ((name: "Bolt", units: 1, price: 2),),
  options: ("header-title-size": 14),
))

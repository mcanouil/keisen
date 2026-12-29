// A dash list in a border is read as it is in a style.
// expect: display-table: a length for table-border-top dash needs a unit
// expect: got 4.
// expect: Write it as a string, for example "2cm" or "0.5em".
#import "../../lib.typ": *

#display-table(spec: (
  kind: "display-table",
  data: ((name: "Bolt", units: 1, price: 2),),
  options: ("table-border-top": (paint: "#08519c", dash: (4, 2))),
))

// A colour is a hex string, so a colour name is refused.
// expect: display-table: row-striping-fill is not a colour
// expect: got "red".
// expect: Write it as a hex string, for example "#08519c".
#import "../../lib.typ": *

#display-table(spec: (
  kind: "display-table",
  data: ((name: "Bolt", units: 1, price: 2),),
  options: ("row-striping-fill": "red"),
))

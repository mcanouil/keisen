// The paint of a border is a hex string too.
// expect: display-table: table-border-top paint is not a colour
// expect: got "red".
// expect: Write it as a hex string, for example "#08519c".
#import "../../lib.typ": *

#display-table(spec: (
  kind: "display-table",
  data: ((name: "Bolt", units: 1, price: 2),),
  options: ("table-border-top": (paint: "red", thickness: "1pt")),
))

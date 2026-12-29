// The thickness of a border takes no percentage.
// expect: display-table: not a thickness for table-border-top
// expect: got "10%".
// expect: Write a number and one of pt, mm, cm, in, em, or "auto".
#import "../../lib.typ": *

#display-table(spec: (
  kind: "display-table",
  data: ((name: "Bolt", units: 1, price: 2),),
  options: ("table-border-top": (paint: "#08519c", thickness: "10%")),
))

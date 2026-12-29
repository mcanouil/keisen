// A colour name in a border is reported with both forms that a string takes.
// expect: display-table: not a thickness for table-border-top
// expect: got "red".
// expect: Write a number and one of pt, mm, cm, in, em, or a colour such as "#08519c".
#import "../../lib.typ": *

#display-table(spec: (
  kind: "display-table",
  data: ((name: "Bolt", units: 1, price: 2),),
  options: ("table-border-top": "red"),
))

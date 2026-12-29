// A thickness takes no share of the table width.
// expect: display-table: not a thickness
// expect: got "1fr".
// expect: Write a number and one of pt, mm, cm, in, em, or a colour such as "#08519c".
#import "../../lib.typ": *

#display-table(spec: (
  kind: "display-table",
  data: ((name: "Bolt", units: 1, price: 2),),
  styles: ((style: (stroke: "1fr"), columns: "units"),),
))

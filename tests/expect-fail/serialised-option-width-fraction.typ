// A fraction is for a column. The table itself takes a percentage.
// expect: display-table: not a width for table-width
// expect: got "1fr".
// expect: Write a number and one of pt, mm, cm, in, em, %, or "auto".
#import "../../lib.typ": *

#display-table(spec: (
  kind: "display-table",
  data: ((name: "Bolt", units: 1, price: 2),),
  options: ("table-width": "1fr"),
))

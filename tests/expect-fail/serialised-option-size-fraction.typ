// A size takes no share of the table width.
// expect: display-table: not a length for header-title-size
// expect: got "1fr".
// expect: Write a number and one of pt, mm, cm, in, em.
#import "../../lib.typ": *

#display-table(spec: (
  kind: "display-table",
  data: ((name: "Bolt", units: 1, price: 2),),
  options: ("header-title-size": "1fr"),
))

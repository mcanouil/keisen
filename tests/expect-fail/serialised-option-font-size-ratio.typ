// The table font size takes no percentage.
// expect: display-table: not a length for table-font-size
// expect: got "90%".
// expect: Write a number and one of pt, mm, cm, in, em.
#import "../../lib.typ": *

#display-table(spec: (
  kind: "display-table",
  data: ((name: "Bolt", units: 1, price: 2),),
  options: ("table-font-size": "90%"),
))

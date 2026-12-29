// A text size takes no percentage.
// expect: display-table: not a text size
// expect: got "50%".
// expect: Write a number and one of pt, mm, cm, in, em.
#import "../../lib.typ": *

#display-table(spec: (
  kind: "display-table",
  data: ((name: "Bolt", units: 1, price: 2),),
  styles: ((style: (text: (size: "50%")), columns: "units"),),
))

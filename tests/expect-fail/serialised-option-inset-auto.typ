// The inset option has no automatic value, unlike the inset of a style.
// expect: display-table: not a length for cell-inset
// expect: got "auto".
// expect: Write a number and one of pt, mm, cm, in, em.
#import "../../lib.typ": *

#display-table(spec: (
  kind: "display-table",
  data: ((name: "Bolt", units: 1, price: 2),),
  options: ("cell-inset": "auto"),
))

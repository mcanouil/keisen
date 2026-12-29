// A unit that Typst does not have is named with the units that it has.
// expect: display-table: not a length for stub-indent-step
// expect: got "4px".
// expect: Write a number and one of pt, mm, cm, in, em, fr, %.
#import "../../lib.typ": *

#display-table(spec: (
  kind: "display-table",
  data: ((name: "Bolt", units: 1, price: 2),),
  options: ("stub-indent-step": "4px"),
))

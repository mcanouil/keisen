// A style takes one inset for the cells that it names.
// expect: display-table: inset must be a length or a dictionary of sides
// expect: got ("4pt", "2pt").
// expect: Write "4pt" or (x: "4pt"), in braces in JSON.
#import "../../lib.typ": *

#display-table(spec: (
  kind: "display-table",
  data: ((name: "Bolt", units: 1, price: 2),),
  styles: ((style: (inset: ("4pt", "2pt")), columns: "units"),),
))

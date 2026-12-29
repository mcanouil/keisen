// A serialised percentage is a ratio once read.
// expect: display-table: inset must be a length, since a ratio can crash the Typst compiler
// expect: got 50%.
// expect: Write 0.5em or (x: 0.5em).
#import "../../lib.typ": *
#set page(width: auto, height: auto, margin: 0.5cm)
#display-table(spec: (
  kind: "display-table",
  data: ((a: 1),),
  styles: ((style: (inset: (y: "50%")), columns: "a"),),
))

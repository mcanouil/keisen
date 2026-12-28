// Typst reads a stroke as sides or as one stroke, not both.
// expect: display-table: stroke mixes sides and stroke keys
// expect: got (bottom: "1pt", paint: "#000000").
// expect: Write one stroke for all sides, or one for each side.

#import "../../lib.typ": display-table

#display-table(spec: (
  kind: "display-table",
  data: ((units: 1),),
  styles: ((style: (stroke: (bottom: "1pt", paint: "#000000")), part: "body"),),
))

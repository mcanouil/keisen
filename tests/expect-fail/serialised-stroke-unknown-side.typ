// A misspelled side of a stroke is named.
// expect: display-table: stroke has an unknown key botom
// expect: got "1pt".
// expect: A stroke takes the sides left, right, top, bottom, x, y, rest, or the keys paint, thickness, cap, join, dash, miter-limit.

#import "../../lib.typ": display-table

#display-table(spec: (
  kind: "display-table",
  data: ((units: 1),),
  styles: ((style: (stroke: (botom: "1pt")), part: "body"),),
))

// The vertical placement of the cells takes the vertical names only.
// expect: table-options: cell-vertical-align must be one of "top", "horizon", "bottom", "auto"
// expect: got "center"

#import "../../lib.typ": display-table

#display-table(spec: (
  kind: "display-table",
  data: ((units: 1),),
  options: ("cell-vertical-align": "center"),
))

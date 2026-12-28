// An alignment option takes the names a column alignment takes, and no other.
// expect: table-options: header-align must be one of "start", "end", "center", "left", "right"
// expect: got "middle"

#import "../../lib.typ": display-table

#display-table(spec: (
  kind: "display-table",
  data: ((units: 1),),
  header: (title: "Sales"),
  options: ("header-align": "middle"),
))

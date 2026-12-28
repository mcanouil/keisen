// A spanner covers an array of columns.
// expect: table-spanner: columns must be an array
// expect: got "units".
// expect: Write it as items in square brackets in JSON.

#import "../../lib.typ": display-table

#display-table(spec: (
  kind: "display-table",
  data: ((units: 1),),
  spanners: ((label: "S", columns: "units"),),
))

// and joins an array of predicates.
// expect: predicate: and must be an array
// expect: got "x".
// expect: Write it as items in square brackets in JSON.

#import "../../lib.typ": display-table

#display-table(spec: (
  kind: "display-table",
  data: ((units: 1),),
  row-groups: ((label: "G", rows: ("and": "x")),),
))

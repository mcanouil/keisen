// not takes a comparison or a composite.
// expect: predicate: not must be a dictionary
// expect: got "x".
// expect: Write it as keys with values, in braces in JSON.

#import "../../lib.typ": display-table

#display-table(spec: (
  kind: "display-table",
  data: ((units: 1),),
  row-groups: ((label: "G", rows: ("not": "x")),),
))

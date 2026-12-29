// hidden takes a name or an array of names.
// expect: columns-hide: hidden must be a column name or an array
// expect: got 1.
// expect: Write it as items in square brackets in JSON.

#import "../../lib.typ": display-table

#display-table(spec: (
  kind: "display-table",
  data: ((units: 1),),
  hidden: 1,
))

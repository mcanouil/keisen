// A list key holds an array, even of one entry.
// expect: display-table: styles must be an array
// expect: got 1.
// expect: Write it as items in square brackets in JSON.

#import "../../lib.typ": display-table

#display-table(spec: (
  kind: "display-table",
  data: ((units: 1),),
  styles: 1,
))

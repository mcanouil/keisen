// A formatter is named by a string.
// expect: display-table: format name must be a string
// expect: got 5.
// expect: Name the built-in: (name: "format-number", ..).
#import "../../lib.typ": *

#display-table(spec: (
  kind: "display-table",
  data: ((name: "Bolt", units: 1, price: 2),),
  formats: ((name: 5, columns: "units"),),
))

// A location written as the name of its part has no keys to read.
// expect: table-footnote: a location must be a dictionary
// expect: got "body".
// expect: Write it as keys with values, in braces in JSON.

#import "../../lib.typ": display-table

#display-table(spec: (
  kind: "display-table",
  data: ((units: 1),),
  footnotes: ((note: "n", locations: "body"),),
))

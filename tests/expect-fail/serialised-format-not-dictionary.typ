// A format written as the name of its formatter has no keys to read.
// expect: display-table: a formats entry must be a dictionary
// expect: got "format-number".
// expect: Write it as keys with values, in braces in JSON.

#import "../../lib.typ": display-table

#display-table(spec: (
  kind: "display-table",
  data: ((units: 1),),
  formats: ("format-number",),
))

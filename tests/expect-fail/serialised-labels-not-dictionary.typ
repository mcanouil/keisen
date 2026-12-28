// Labels are keyed by column name, so an array of them names no column.
// expect: columns-label: labels must be a dictionary
// expect: got ("Units",).
// expect: Write it as keys with values, in braces in JSON.

#import "../../lib.typ": display-table

#display-table(spec: (
  kind: "display-table",
  data: ((units: 1),),
  labels: ("Units",),
))

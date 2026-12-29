// A `rows` key in a column-labels location selects nothing, because
// cells-column-labels takes no rows.
// expect: table-footnote: a location in column-labels takes no rows
// expect: got 0.
// expect: cells-column-labels() takes columns.

#import "../../lib.typ": display-table

#display-table(spec: (
  kind: "display-table",
  data: ((units: 1),),
  footnotes: ((note: "n", locations: (part: "column-labels", rows: 0)),),
))

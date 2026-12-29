// A misspelled property had no effect on the cell.
// expect: table-style: style property must be one of "text", "fill", "stroke", "align", "inset"
// expect: got "fil"
#import "../../lib.typ": *
#set page(width: auto, height: auto, margin: 0.5cm)
#display-table(
  (name: ("Bolt",), units: (5,)),
  table-style(
    (fil: red),
    locations: cells-body(),
  ),
)

// An alignment written as a string.
// expect: style: align must be an alignment or auto
// expect: got "left".
// expect: Write align: center + horizon.
#import "../../lib.typ": *
#set page(width: auto, height: auto, margin: 0.5cm)
#display-table(
  (name: ("Bolt",), units: (5,)),
  table-style(
    style(align: "left"),
    locations: cells-body(),
  ),
)

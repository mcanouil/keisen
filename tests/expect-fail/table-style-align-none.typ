// A dictionary written by hand does not go through style().
// expect: table-style: align must be an alignment or auto
// expect: got none.
// expect: Write align: center + horizon.
#import "../../lib.typ": *
#set page(width: auto, height: auto, margin: 0.5cm)
#display-table(
  (name: ("Bolt",), units: (5,)),
  table-style(
    (align: none),
    locations: cells-body(),
  ),
)

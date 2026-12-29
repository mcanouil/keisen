// A thickness with no unit.
// expect: style: stroke must be a stroke, a length, a colour, a gradient, a tiling, a dictionary or none
// expect: got 1.
// expect: Write stroke: 1pt + black.
#import "../../lib.typ": *
#set page(width: auto, height: auto, margin: 0.5cm)
#display-table(
  (name: ("Bolt",), units: (5,)),
  table-style(
    style(stroke: 1),
    locations: cells-body(),
  ),
)

// An inset with no unit.
// expect: style: inset must be a length, a ratio, a dictionary of sides or auto
// expect: got 4.
// expect: Write inset: 4pt or inset: (x: 4pt).
#import "../../lib.typ": *
#set page(width: auto, height: auto, margin: 0.5cm)
#display-table(
  (name: ("Bolt",), units: (5,)),
  table-style(
    style(inset: 4),
    locations: cells-body(),
  ),
)

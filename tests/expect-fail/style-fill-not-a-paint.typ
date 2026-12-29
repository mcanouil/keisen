// A colour written as a string.
// expect: style: fill must be a colour, a gradient, a tiling, none or auto
// expect: got "red".
// expect: Write fill: aqua or fill: rgb("#08519c").
#import "../../lib.typ": *
#set page(width: auto, height: auto, margin: 0.5cm)
#display-table(
  (name: ("Bolt",), units: (5,)),
  table-style(
    style(fill: "red"),
    locations: cells-body(),
  ),
)

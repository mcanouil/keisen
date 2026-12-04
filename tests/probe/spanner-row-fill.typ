// A style on every spanner fills the whole spanner row, the cell over the stub
// included. The renderer emitted that cell with no style lookup at all, so a
// filled spanner row kept a blank corner.
//
// The spanner covers every column beside the stub and a later style paints it
// green, so red can only come from the cell over the stub.
//
// expect-svg: #ff0000
// expect-svg: #00ff00

#import "../../lib.typ": *

#set page(width: auto, height: auto, margin: 0.5cm)

#display-table(
  (id: ("1", "2"), x: (3.2, 4.1), y: (5.1, 3.4)),
  table-stub(rowname: "id"),
  table-spanner([coords], ("x", "y")),
  table-style(style(fill: rgb("#ff0000")), locations: cells-column-spanners()),
  table-style(style(fill: rgb("#00ff00")), locations: cells-column-spanners(spanners: [coords])),
)

// expect: columns-align: alignment must be an alignment or auto
// expect: got "left".
// expect: Write left, center or right.
#import "../../lib.typ": *
#set page(width: auto, height: auto, margin: 0.5cm)
#display-table(
  (units: (1, 2), price: (1.5, 2.5)),
  columns-align("left"),
)

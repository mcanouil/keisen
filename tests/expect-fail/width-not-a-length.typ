// expect: columns-width: the width of units must be a length, a ratio, a fraction or auto
// expect: got 5.
// expect: Write 2cm, 20% or 1fr.
#import "../../lib.typ": *
#set page(width: auto, height: auto, margin: 0.5cm)
#display-table(
  (units: (1, 2), price: (1.5, 2.5)),
  columns-width((units: 5)),
)

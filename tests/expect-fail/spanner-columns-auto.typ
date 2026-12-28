// Other directives take auto for every column. A spanner does not.
// expect: table-spanner: columns must be a name or an array of names
// expect: got auto.
// expect: Write "price" or ("units", "price").
#import "../../lib.typ": *
#set page(width: auto, height: auto, margin: 0.5cm)
#display-table(
  (units: (1, 2), price: (1.5, 2.5)),
  table-spanner([Figures], auto),
)

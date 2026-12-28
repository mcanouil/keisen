// A spanner covers a run of adjacent columns, so a filter has no place here.
// expect: table-spanner: columns must be a name or an array of names
// expect: got (..) => ...
// expect: Write "price" or ("units", "price").
#import "../../lib.typ": *
#set page(width: auto, height: auto, margin: 0.5cm)
#display-table(
  (units: (1, 2), price: (1.5, 2.5)),
  table-spanner([Figures], name => name != "units"),
)

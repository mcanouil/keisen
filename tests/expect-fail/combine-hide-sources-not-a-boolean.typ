// expect: columns-combine: hide-sources must be true or false
// expect: got "no"
#import "../../lib.typ": *
#set page(width: auto, height: auto, margin: 0.5cm)
#display-table(
  (units: (1, 2), price: (1.5, 2.5)),
  columns-combine("range", ("units", "price"), (low, high) => [#low to #high], hide-sources: "no"),
)

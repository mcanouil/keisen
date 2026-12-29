// The functions of a summary are a dictionary from a row label to a function.
// expect: summary-rows: functions must be a dictionary of labels to functions
// expect: got 5.
// expect: Write (Total: aggregate-sum).
#import "../../lib.typ": *
#set page(width: auto, height: auto, margin: 0.5cm)
#display-table(
  (region: ("N", "N"), product: ("Bolt", "Nut"), units: (5, 3)),
  table-stub(rowname: "product", group: "region"),
  summary-rows(functions: 5),
)

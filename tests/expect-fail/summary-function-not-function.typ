// The name of an aggregation is not the aggregation.
// expect: summary-rows: functions entry "Total" must be a function
// expect: got "sum".
// expect: Write (Total: aggregate-sum).
#import "../../lib.typ": *
#set page(width: auto, height: auto, margin: 0.5cm)
#display-table(
  (region: ("N", "N"), product: ("Bolt", "Nut"), units: (5, 3)),
  table-stub(rowname: "product", group: "region"),
  summary-rows(functions: (Total: "sum"), columns: "units"),
)

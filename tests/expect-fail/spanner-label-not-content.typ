// The label comes first, so an array here is often the columns.
// expect: table-spanner: label must be content, a string, a symbol, a number or none
// expect: got ("units",).
// expect: Write [text] or "text".
#import "../../lib.typ": *
#set page(width: auto, height: auto, margin: 0.5cm)
#display-table(
  (name: ("Bolt",), units: (5,)),
  table-spanner(("units",), [Sales]),
)

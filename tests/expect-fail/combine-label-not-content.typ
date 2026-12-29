// The label of a combined column also takes auto, which is its name.
// expect: columns-combine: label must be content, a string, a symbol, a number, none or auto
// expect: got true.
// expect: Write [text] or "text".
#import "../../lib.typ": *
#set page(width: auto, height: auto, margin: 0.5cm)
#display-table(
  (name: ("Bolt",), units: (5,)),
  columns-combine("both", ("name", "units"), (name, units) => [#name #units], label: true),
)

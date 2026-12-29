// A label of this type used to print as Typst code, such as `true`.
// expect: table-row-group: label must be content, a string, a symbol, a number or none
// expect: got true.
// expect: Write [text] or "text".
#import "../../lib.typ": *
#set page(width: auto, height: auto, margin: 0.5cm)
#display-table(
  (name: ("Bolt",), units: (5,)),
  table-row-group(true, 0),
)

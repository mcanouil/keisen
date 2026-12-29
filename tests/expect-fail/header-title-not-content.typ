// An array is not one title. It failed in Typst's words, deep in the package.
// expect: table-header: title must be content, a string, a symbol, a number or none
// expect: got ("Sales", 2026).
// expect: Write [text] or "text".
#import "../../lib.typ": *
#set page(width: auto, height: auto, margin: 0.5cm)
#display-table(
  (name: ("Bolt",), units: (5,)),
  table-header(title: ("Sales", 2026)),
)

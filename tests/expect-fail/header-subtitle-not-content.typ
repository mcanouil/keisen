// A subtitle that is a boolean, such as the result of a test.
// expect: table-header: subtitle must be content, a string, a symbol, a number or none
// expect: got true.
// expect: Write [text] or "text".
#import "../../lib.typ": *
#set page(width: auto, height: auto, margin: 0.5cm)
#display-table(
  (name: ("Bolt",), units: (5,)),
  table-header(title: [Sales], subtitle: true),
)

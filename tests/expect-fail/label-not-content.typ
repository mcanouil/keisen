// The message names the column, since one call labels several.
// expect: columns-label: the label of units must be content, a string, a symbol, a number or none
// expect: got false.
// expect: Write [text] or "text".
#import "../../lib.typ": *
#set page(width: auto, height: auto, margin: 0.5cm)
#display-table(
  (name: ("Bolt",), units: (5,)),
  columns-label(name: [Name], units: false),
)

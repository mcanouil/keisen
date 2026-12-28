// The array has no display of its own, so a cell with no format cannot show it.
// expect: display-table: a cell holds an array, which has no display of its own
// expect: got (1, 2).
// expect: Name the column in format() and return the text to show.
#import "../../lib.typ": *
#set page(width: auto, height: auto, margin: 0.5cm)
#display-table(
  (value: ((1, 2),)),
)

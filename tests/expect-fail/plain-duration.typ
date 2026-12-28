// The duration has no display of its own, so a cell with no format cannot show it.
// expect: display-table: a cell holds a duration, which has no display of its own
// expect: got duration(days: 1).
// expect: Name the column in format() and return the text to show.
#import "../../lib.typ": *
#set page(width: auto, height: auto, margin: 0.5cm)
#display-table(
  (value: (duration(days: 1),)),
)

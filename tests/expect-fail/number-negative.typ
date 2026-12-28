// A negative number is written with a minus sign or in parentheses, and there
// is no third form.
// expect: format-percent: negative must be one of "minus", "parentheses"
// expect: got "brackets"

#import "../../lib.typ": *

#set page(width: auto, height: auto, margin: 0.5cm)

#display-table(
  (change: (-0.15,)),
  format-percent("change", negative: "brackets"),
)

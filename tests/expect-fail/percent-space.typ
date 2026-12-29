// `space` is a switch, not the space to write.
// expect: format-percent: space must be a boolean
// expect: got " "

#import "../../lib.typ": *

#set page(width: auto, height: auto, margin: 0.5cm)

#display-table(
  (units: (0.5,)),
  format-percent("units", space: " "),
)

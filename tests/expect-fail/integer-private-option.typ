// The place beside a compact unit follows the formatter, and no option changes it.
// expect: format-integer: unknown option unit-place
// expect: got false.
// expect: See the reference for the options that this formatter takes.

#import "../../lib.typ": *

#set page(width: auto, height: auto, margin: 0.5cm)

#display-table(
  (units: (1500,)),
  format-integer("units", compact: true, unit-place: false),
)

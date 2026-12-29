// An option that is passed on is refused under the name the caller wrote.
// expect: format-percent: unknown option exponent
// expect: got [X].
// expect: See the reference for the options that this formatter takes.

#import "../../lib.typ": *

#set page(width: auto, height: auto, margin: 0.5cm)

#display-table(
  (units: (1500,)),
  format-percent("units", exponent: [X]),
)

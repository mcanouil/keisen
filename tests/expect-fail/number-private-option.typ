// The slot after the digits is internal. A unit after the number is a suffix.
// expect: format-number: unknown option exponent
// expect: got [e9].
// expect: See the reference for the options that this formatter takes.

#import "../../lib.typ": *

#set page(width: auto, height: auto, margin: 0.5cm)

#display-table(
  (units: (1500,)),
  format-number("units", exponent: [e9]),
)

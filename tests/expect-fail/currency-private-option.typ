// An option that is passed on is refused under the name the caller wrote.
// expect: format-currency: unknown option scope
// expect: got 7.
// expect: See the reference for the options that this formatter takes.

#import "../../lib.typ": *

#set page(width: auto, height: auto, margin: 0.5cm)

#display-table(
  (units: (1500,)),
  format-currency("units", scope: 7),
)

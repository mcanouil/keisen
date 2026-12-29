// A currency is named by its code, not by a symbol written as content.
// expect: format-currency: currency must be a string
// expect: got [€].
// expect: Write an ISO 4217 code, such as "EUR".

#import "../../lib.typ": *

#set page(width: auto, height: auto, margin: 0.5cm)

#display-table(
  (units: (1234,)),
  format-currency("units", currency: [€]),
)

// The name that an error reports is not for a caller to set.
// expect: format: unknown option scope
// expect: got "format-size".
// expect: See the reference for the options that this formatter takes.

#import "../../lib.typ": *

#set page(width: auto, height: auto, margin: 0.5cm)

#display-table(
  (units: (1500,)),
  format("units", value => [#value], scope: "format-size"),
)

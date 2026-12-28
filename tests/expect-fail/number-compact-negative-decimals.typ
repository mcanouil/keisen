// A negative count rounds to tens or more, which leaves nothing of a number
// that is below a thousand in its unit.
// expect: format-number: decimals must be 0 or more when compact is true
// expect: got -1.
// expect: Use significant to round to fewer digits.

#import "../../lib.typ": *

#set page(width: auto, height: auto, margin: 0.5cm)

#display-table(
  (units: (1234,)),
  format-number("units", compact: true, decimals: -1),
)

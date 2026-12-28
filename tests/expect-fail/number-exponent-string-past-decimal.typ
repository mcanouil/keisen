// A decimal does not hold 1e-40, so the string is refused as the float is.
// expect: format-number: value is not a finite number
// expect: got "1e-40".
// expect: Only finite numbers are formatted here; use format() for anything else.
#import "../../lib.typ": *
#set page(width: auto, height: auto, margin: 0.5cm)
#display-table((p: ("0.04", "1e-40")), format-number("p"))

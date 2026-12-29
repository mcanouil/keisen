// A float reads 1e400 as infinity, and the string is still a finite number.
// expect: format-scientific: value is larger than a decimal holds
// expect: got "1e400".
// expect: Use format() for this value.

#import "../../lib.typ": *

#set page(width: auto, height: auto, margin: 0.5cm)

#display-table(
  (size: ("1e5", "1e400")),
  format-scientific("size"),
)

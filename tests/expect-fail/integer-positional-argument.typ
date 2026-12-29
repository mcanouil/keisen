// Forwarded options are named, so a second column written beside the first
// would be left unformatted in silence.
// expect: format-integer: takes one column selector
// expect: got "m".
// expect: Name several columns as an array, such as ("units", "stock").

#import "../../lib.typ": *

#set page(width: auto, height: auto, margin: 0.5cm)

#display-table(
  (n: (1,), m: (2,)),
  format-integer("n", "m"),
)

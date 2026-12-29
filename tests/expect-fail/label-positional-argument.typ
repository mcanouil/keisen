// expect: columns-label: labels are named arguments
// expect: got "n".
// expect: Write columns-label(mass: [Mass]).

#import "../../lib.typ": *

#set page(width: auto, height: auto, margin: 0.5cm)

#display-table(
  (n: (1,)),
  columns-label("n"),
)

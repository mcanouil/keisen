// expect: format-nanoplot: baseline must be a length, a ratio, an alignment, a dictionary or auto
// expect: got "x".
// expect: Give a length or a ratio, such as 15%.

#import "../../lib.typ": *

#set page(width: auto, height: auto, margin: 0.5cm)

#format-nanoplot("trend", plot: nanoplot-line(), baseline: "x")

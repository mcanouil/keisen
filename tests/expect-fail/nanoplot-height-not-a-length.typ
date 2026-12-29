// expect: format-nanoplot: height must be a length or a ratio
// expect: got "x".
// expect: Give it in em or pt.

#import "../../lib.typ": *

#set page(width: auto, height: auto, margin: 0.5cm)

#format-nanoplot("trend", plot: nanoplot-line(), height: "x")

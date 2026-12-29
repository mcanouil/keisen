// expect: nanoplot-line: thickness must be a length
// expect: got "x".
// expect: Give it in em or pt.

#import "../../lib.typ": *

#set page(width: auto, height: auto, margin: 0.5cm)

#nanoplot-line(thickness: "x")

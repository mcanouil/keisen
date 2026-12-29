// expect: nanoplot-points: stroke must be a colour, a gradient, a tiling or auto
// expect: got none.
// expect: Give a colour such as rgb("#c33"), and set the width of the line with thickness.

#import "../../lib.typ": *

#set page(width: auto, height: auto, margin: 0.5cm)

#nanoplot-points(stroke: none)

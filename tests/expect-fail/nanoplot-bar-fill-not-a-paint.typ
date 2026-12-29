// expect: nanoplot-bar: fill must be a colour, a gradient, a tiling, none or auto
// expect: got "x".
// expect: Give a colour such as rgb("#c33").

#import "../../lib.typ": *

#set page(width: auto, height: auto, margin: 0.5cm)

#nanoplot-bar(fill: "x")

// Each entry of an array is checked, sides included.
// expect: table-options: cell-inset must be a length, since a ratio can crash the Typst compiler
// expect: got 50%.
// expect: Write 0.5em or (x: 0.5em).
#import "../../lib.typ": *
#set page(width: auto, height: auto, margin: 0.5cm)
#display-table((a: (1, 2), b: (3, 4)), table-options(cell-inset: (2pt, (y: 50%))))

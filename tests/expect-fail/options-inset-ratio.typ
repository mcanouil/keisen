// A ratio inset can panic the compiler, so no ratio is an inset (typst/typst#6863).
// expect: table-options: cell-inset must be a length, since a ratio can crash the Typst compiler
// expect: got 50%.
// expect: Write 0.5em or (x: 0.5em).
#import "../../lib.typ": *
#set page(width: auto, height: auto, margin: 0.5cm)
#display-table((a: (1, 2)), table-options(cell-inset: 50%))

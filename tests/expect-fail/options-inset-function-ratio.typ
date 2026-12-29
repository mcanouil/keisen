// What a function returns is checked when Typst calls it.
// expect: table-options: cell-inset must be a length, since a ratio can crash the Typst compiler
// expect: got 50%.
// expect: Write 0.5em or (x: 0.5em).
#import "../../lib.typ": *
#set page(width: auto, height: auto, margin: 0.5cm)
#display-table((a: (1, 2)), table-options(cell-inset: (x, y) => (y: 50%)))

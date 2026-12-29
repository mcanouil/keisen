// A theme is checked as a table-options call is.
// expect: display-table: cell-inset must be a length, since a ratio can crash the Typst compiler
// expect: got 10%.
// expect: Write 0.5em or (x: 0.5em).
#import "../../lib.typ": *
#set page(width: auto, height: auto, margin: 0.5cm)
#display-table((a: (1, 2)), theme: (cell-inset: 10%))

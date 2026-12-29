// expect: table-options: row-border must be a stroke, a length, a colour, a gradient, a tiling, a dictionary or none
// expect: got "thick".
// expect: Write 0.5pt + black or none.
#import "../../lib.typ": display-table, table-options
#display-table((units: (1,)), table-options(row-border: "thick"))

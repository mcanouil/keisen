// expect: table-options: row-striping-fill must be a colour, a gradient, a tiling, none or auto
// expect: got "red".
// expect: Write red, luma(245) or none.
#import "../../lib.typ": display-table, table-options
#display-table((units: (1,)), table-options(row-striping-fill: "red"))

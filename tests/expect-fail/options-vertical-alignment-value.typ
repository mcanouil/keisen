// expect: table-options: cell-vertical-align must be a vertical alignment or auto
// expect: got center.
// expect: Write top, horizon or bottom.
#import "../../lib.typ": display-table, table-options
#display-table((units: (1,)), table-options(cell-vertical-align: center))

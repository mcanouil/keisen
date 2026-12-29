// expect: table-options: header-align must be an alignment or auto
// expect: got "center".
// expect: Write start, center or end.
#import "../../lib.typ": display-table, table-options
#display-table((units: (1,)), table-options(header-align: "center"))

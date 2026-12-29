// expect: table-options: summary-weight must be a string or an integer
// expect: got 1.5.
// expect: Write "bold" or 700.
#import "../../lib.typ": display-table, table-options
#display-table((units: (1,)), table-options(summary-weight: 1.5))

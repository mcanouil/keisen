// A number with no decimal mark reads as a different number.
// expect: table-options: number-decimal-separator must be a string, a symbol or content
// expect: got none

#import "../../lib.typ": display-table, table-options

#display-table((units: (1.5,)), table-options(number-decimal-separator: none))

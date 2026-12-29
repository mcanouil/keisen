// A separator is text, and a theme is held to it as table-options is.
// expect: display-table: number-decimal-separator must be a string, a symbol or content
// expect: got 5

#import "../../lib.typ": display-table, format-number

#display-table((units: (1.5,)), format-number("units"), theme: ("number-decimal-separator": 5))

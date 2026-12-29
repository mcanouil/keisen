// An array has no display of its own, so the constructor refuses it.
// expect: substitute-zero: replacement must be content, a string, a symbol, a number or none
// expect: got (1, 2).
// expect: Write [text] or "text".
#import "../../lib.typ": *

#display-table((units: (1, 0)), substitute-zero("units", replacement: (1, 2)))

// A replacement of true used to print as text with no message.
// expect: substitute-missing: replacement must be content, a string, a symbol, a number or none
// expect: got true.
// expect: Write [text] or "text".
#import "../../lib.typ": *

#display-table((units: (1, none)), substitute-missing("units", replacement: true))

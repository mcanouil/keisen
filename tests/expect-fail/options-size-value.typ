// expect: table-options: header-title-size must be a length
// expect: got "big".
// expect: Write 9pt or 0.9em.
#import "../../lib.typ": display-table, table-options
#display-table((units: (1,)), table-options(header-title-size: "big"))

// expect: table-options: stub-indent-step must be a length, a ratio or a fraction
// expect: got "x".
// expect: Write 1em.
#import "../../lib.typ": display-table, table-options
#display-table((units: (1,)), table-options(stub-indent-step: "x"))

// A switch that keisen reads takes a boolean. A string is not one, and it failed
// in the renderer with a Typst error.
// expect: table-options: row-striping must be a boolean
// expect: got "yes"

#import "../../lib.typ": display-table, table-options

#display-table((units: (1, 2)), table-options(row-striping: "yes"))

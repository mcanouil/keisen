// `table-align` is not an option. A table takes its place on the page from the
// document, so the key is refused like any other unknown name.
// expect: table-options: unknown option table-align
// expect: See the reference for the option names this version reads.
#import "../../lib.typ": *
#set page(width: auto, height: auto, margin: 0.5cm)
#display-table(
  (units: (1, 2), price: (1.5, 2.5)),
  table-options(table-align: end),
)

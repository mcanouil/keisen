// expect: columns-width: a nanoplot column has no room for its plot beside the stub indent
// expect: got 2em.
// expect: Widen the column, or lower stub-indent-step.
#import "/lib.typ": *

#display-table(
  (trend: ((1, 2),), level: (2,)),
  table-stub(rowname: "trend", indent: "level"),
  format-nanoplot("trend", plot: nanoplot-line()),
  columns-width((trend: 2em)),
)

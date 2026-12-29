// expect: stub-indent-step: a nanoplot stub with a fixed width needs an indent given as a length
// expect: got 10%.
// expect: Give a length, such as 1em.
#import "/lib.typ": *

#display-table(
  (trend: ((1, 2),), level: (1,)),
  table-stub(rowname: "trend", indent: "level"),
  format-nanoplot("trend", plot: nanoplot-line()),
  columns-width((trend: 8em)),
  table-options(stub-indent-step: 10%),
)

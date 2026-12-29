// expect: columns-width: a combined column is narrower than its nanoplot
// expect: got 3em.
// expect: Widen the column, or give format-nanoplot a smaller width.
#import "/lib.typ": *

#display-table(
  (trend: ((1, 2),), name: ("a",)),
  format-nanoplot("trend", plot: nanoplot-line()),
  columns-combine("trend", ("trend", "name"), (trend, name) => [#trend #name]),
  columns-width((trend: 3em)),
)

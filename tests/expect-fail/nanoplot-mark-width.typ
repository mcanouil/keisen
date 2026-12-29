// expect: columns-width: a nanoplot column has no room for its plot beside the footnote mark
// expect: got 10.5pt.
// expect: Widen the column, or put the footnote on the column label.
#import "/lib.typ": *

#display-table(
  (trend: ((1, 2),)),
  format-nanoplot("trend", plot: nanoplot-line()),
  columns-width((trend: 10.5pt)),
  table-footnote([A note.], locations: cells-body()),
)

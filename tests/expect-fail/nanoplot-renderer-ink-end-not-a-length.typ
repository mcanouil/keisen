// expect: format-nanoplot: ink-end must return a length
// expect: got 3.
// expect: Return the distance from the left edge of the plot, such as 2em.
#import "/lib.typ": *

#display-table(
  (trend: ((1, 2),)),
  format-nanoplot("trend", plot: nanoplot-line() + (ink-end: (value, domain: none, width: none) => 3)),
  table-footnote([A note.], locations: cells-body()),
)

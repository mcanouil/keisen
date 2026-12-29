// expect: format-nanoplot: ink-end must be a function
// expect: got 3pt.
// expect: Leave the key out for a mark at the edge of the plot.
#import "/lib.typ": *

#display-table(
  (trend: ((1, 2),)),
  format-nanoplot("trend", plot: nanoplot-line() + (ink-end: 3pt)),
)

// expect: format-nanoplot: height cannot be auto with a line, points or bar plot
// expect: got auto.
// expect: Give it in em or pt.

#import "../../lib.typ": *

#set page(width: auto, height: auto, margin: 0.5cm)

#display-table(((trend: (1, 3, 2)),), format-nanoplot("trend", plot: nanoplot-line(), height: auto))

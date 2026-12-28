// An explicit domain clips a reading outside it, and an infinity is still refused.
// expect: format-nanoplot: readings must be finite
// expect: got (float.inf,).
// expect: Replace the infinite reading, or write none to leave a gap.
#import "../../lib.typ": *
#set page(width: auto, height: auto, margin: 0.5cm)
#display-table(
  (trend: (float.inf,)),
  format-nanoplot("trend", plot: nanoplot-value-bar(), domain: (0, 10)),
)

// An infinity has no shape to draw, so it is refused and not clipped.
// expect: format-nanoplot: readings must be finite
// expect: got (1.0, float.inf).
// expect: Replace the infinite reading, or write none to leave a gap.
#import "../../lib.typ": *
#set page(width: auto, height: auto, margin: 0.5cm)
#display-table(
  (trend: ((1.0, float.inf),)),
  format-nanoplot("trend", plot: nanoplot-line()),
)

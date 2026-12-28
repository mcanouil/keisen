// A NaN edge gives the plots no scale to share.
// expect: format-nanoplot: domain must be auto or a low and a high
// expect: got (float.nan, 1).
// expect: Write domain: (0, 100), or leave it auto to span the data.
#import "../../lib.typ": *
#set page(width: auto, height: auto, margin: 0.5cm)
#display-table(
  (trend: ((1.0, 2.0),)),
  format-nanoplot("trend", plot: nanoplot-bar(), domain: (float.nan, 1)),
)

// A gap keeps its place: each plot lines up with the full series under it, the
// line breaks at the gap, and the bar slot stays empty.

#import "/lib.typ": *

#set page(width: auto, height: auto, margin: 0.5cm)
#set text(font: "Libertinus Serif", size: 10pt)

#let series = ((1, none, 3, 5), (1, 2, 3, 5), (1, none, 3, none, 5))

#display-table(
  (
    series: ("1, none, 3, 5", "1, 2, 3, 5", "1, none, 3, none, 5"),
    line: series,
    points: series,
    bars: series,
  ),
  columns-label((series: "Series", line: "Line", points: "Points", bars: "Bars")),
  format-nanoplot("line", plot: nanoplot-line()),
  format-nanoplot("points", plot: nanoplot-points()),
  format-nanoplot("bars", plot: nanoplot-bar()),
)

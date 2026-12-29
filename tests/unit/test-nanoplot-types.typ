// The nanoplot arguments are checked for their type only, so every type that
// draws must still build and render.

#import "../../lib.typ": *

#set page(width: auto, height: auto, margin: 0.5cm)

#let paint = tiling(size: (2pt, 2pt))[.]
#let fade = gradient.linear(red, blue)
#let lengths = (1pt, 0.1em, 1pt + 0.1em)

#let series = (trend: (1, 3, none, 2, none, 5))
#let draw(..arguments) = display-table((series,), format-nanoplot(
  "trend",
  ..arguments,
))

#for height in (8pt, 0.8em, 50%, 10% + 4pt) {
  draw(plot: nanoplot-line(), height: height)
  draw(plot: nanoplot-points(), height: height)
  draw(plot: nanoplot-bar(), height: height)
}

// The value bar draws at the height of its box, which can be `auto`.
#display-table(((share: 3),), format-nanoplot(
  "share",
  plot: nanoplot-value-bar(),
  height: auto,
))

#for baseline in (
  2pt,
  15%,
  10% + 1pt,
  auto,
  top,
  (at: horizon, shift: 1pt),
  (:),
) {
  draw(plot: nanoplot-line(), baseline: baseline)
}

#for stroke in (red, fade, paint, auto) {
  draw(plot: nanoplot-line(stroke: stroke))
  draw(plot: nanoplot-points(stroke: stroke))
}

#for length in lengths {
  draw(plot: nanoplot-line(thickness: length))
  draw(plot: nanoplot-points(thickness: length, radius: length))
}

#for fill in (red, fade, paint, none, auto) {
  draw(plot: nanoplot-bar(fill: fill))
}

// A column of lone readings has no line, so a paint of `none` compiles.
#for plot in (nanoplot-line(stroke: none), nanoplot-points(stroke: none)) {
  display-table(((trend: (1, none, 2)),), format-nanoplot("trend", plot: plot))
}

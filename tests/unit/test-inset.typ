// An inset is a length. Every shape that holds lengths still lays the table out
// as the length itself does.

#import "../../lib.typ": *

#set page(width: auto, height: auto, margin: 0.5cm)

#let data = (a: (1, 2), b: (3, 4))
#let height(inset) = measure(display-table(data, table-options(cell-inset: inset))).height

#context {
  for (inset, same) in (
    (4pt, (x: 4pt, y: 4pt)),
    (4pt, (rest: 4pt)),
    (4pt, (4pt,)),
    (4pt, ((y: 4pt),)),
    (4pt, (x, y) => 4pt),
    (4pt, (x, y) => (y: 4pt)),
    (0.5em, (x, y) => 0.5em),
  ) {
    assert.eq(height(same), height(inset), message: repr(same))
  }
  // Three rows, each with the inset above and below.
  assert.eq(height(8pt) - height(4pt), 24pt)
  assert.eq(height((x, y) => 8pt), height(8pt))
}

#display-table(data, table-style(style(inset: (y: 1em, x: 2pt)), locations: cells-column-labels()))

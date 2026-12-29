// A footnote mark sits beside a value that is a block, not on a line of its own.

#import "/lib.typ": *

#set page(width: auto, height: auto, margin: 8pt)

#let picture = image(
  bytes("<svg xmlns='http://www.w3.org/2000/svg' width='20' height='20'><rect width='20' height='20'/></svg>"),
  format: "svg",
)

#let data = (
  image: (picture,) * 2,
  block: (block(width: 2em, height: 2em, fill: gray),) * 2,
  formatted: (1, 2),
  list: ([- one], [- two]),
  short: (block(height: 1pt, width: 1em, fill: gray),) * 2,
)

// A superscript raises its line by a fraction of a point at most.
#context {
  for column in data.keys() {
    for alignment in (start, center, end) {
      let size(location) = measure(display-table(
        data,
        format("formatted", value => block[#value]),
        columns-align(alignment),
        table-source-note([A source note that is wider than the table needs.]),
        table-footnote([N.], locations: location),
      ))
      let elsewhere = size(cells-source-notes())
      let marked = size(cells-body(columns: column, rows: 0))
      assert(
        calc.abs((marked.height - elsewhere.height).pt()) < 1,
        message: column + " " + repr(alignment) + ": " + repr((marked, elsewhere)),
      )
    }
  }
}

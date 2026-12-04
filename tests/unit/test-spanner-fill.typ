// A style on every spanner reaches the whole spanner row: the cells over
// columns no spanner covers, and the cell over the stub, share one address per
// level. Naming a spanner styles that spanner only.

#import "../../src/locations.typ": cells-column-spanners, expand
#import "../../src/spec.typ": build-spec
#import "../../src/parts/marks.typ": assign-marks
#import "../../src/parts/notes.typ": table-footnote
#import "../../src/parts/spanners.typ": table-spanner
#import "../../src/parts/stub.typ": table-stub
#import "../../src/style.typ": build-index, style, style-for, table-style

#let data = (id: ("1", "2"), x: (3.2, 4.1), y: (5.1, 3.4), z: (1, 2))

#let spec = build-spec(
  data,
  (
    table-spanner([coords], ("x", "y")),
    table-spanner([all], ("x", "y", "z"), level: 2),
    table-style(style(fill: red), locations: cells-column-spanners()),
  ),
  (:),
)
#let index = build-index(spec)

#assert.eq(style-for(index, "column-spanners", 1, [coords]), (fill: red))
#assert.eq(style-for(index, "column-spanners", 1, none), (fill: red))
#assert.eq(style-for(index, "column-spanners", 2, none), (fill: red))

// Every spanner means the whole row, but a footnote on every spanner marks the
// spanners only: the unlabelled cells hold no text to carry a mark.
#assert.eq(
  expand(cells-column-spanners(), spec).map(cell => cell.column),
  ([coords], [all], none, none),
)
#let noted = build-spec(
  data,
  (
    table-spanner([coords], ("x", "y")),
    table-footnote([Measured.], locations: cells-column-spanners()),
  ),
  (:),
)
#assert.eq(assign-marks(noted).first().addresses.map(cell => cell.column), ([coords],))

#let named = build-spec(
  data,
  (
    table-spanner([coords], ("x", "y")),
    table-style(style(fill: red), locations: cells-column-spanners(spanners: [coords])),
  ),
  (:),
)
#let named-index = build-index(named)
#assert.eq(style-for(named-index, "column-spanners", 1, [coords]), (fill: red))
#assert.eq(style-for(named-index, "column-spanners", 1, none), (:))

// With a stub, the cell over it is one more unlabelled cell of the row.
#let stubbed = build-spec(
  data,
  (
    table-stub(rowname: "id"),
    table-spanner([coords], ("x", "y")),
    table-style(style(fill: red), locations: cells-column-spanners()),
  ),
  (:),
)
#assert.eq(style-for(build-index(stubbed), "column-spanners", 1, none), (fill: red))

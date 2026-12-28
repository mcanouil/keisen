// Styles are resolved once into an index keyed by cell address, and a later
// directive wins property by property, and side by side for stroke and inset.

#import "../../src/locations.typ": cells-body, cells-column-labels
#import "../../src/spec.typ": build-spec
#import "../../src/style.typ": build-index, merge-styles, style, style-for, table-style

// --- the builder keeps only what was set ---

#assert.eq(style(fill: red), (fill: red))
#assert.eq(style(text: (weight: "bold")).text, (weight: "bold"))
#assert.eq(style(), (:))

// --- the directive is a plain dictionary, like every other ---

#let directive = table-style(style(fill: red), locations: cells-body(columns: "units"))
#assert.eq(directive.kind, "style")

// --- resolution ---

#let spec = build-spec(
  (units: (10, 20), price: (1.5, 2.5)),
  (
    table-style(style(fill: red), locations: cells-body(columns: "units")),
    table-style(
      style(fill: blue, align: center),
      locations: cells-body(columns: "units", rows: row => row.units > 15),
    ),
    table-style(style(text: (weight: "bold")), locations: cells-column-labels()),
  ),
  (:),
)

#let index = build-index(spec)

// The column-wide style reaches the row the second directive does not.
#assert.eq(style-for(index, "body", 0, "units"), (fill: red))

// Where both match, the later one wins property by property, and properties the
// later one does not set survive.
#assert.eq(style-for(index, "body", 1, "units"), (fill: blue, align: center))

// A cell no location named has no style at all.
#assert.eq(style-for(index, "body", 0, "price"), (:))

// Parts other than the body resolve the same way.
#assert.eq(style-for(index, "column-labels", none, "units"), (text: (weight: "bold")))
#assert.eq(style-for(index, "column-labels", none, "price"), (text: (weight: "bold")))

// An empty spec resolves to an empty index rather than failing.
#assert.eq(build-index(build-spec((units: (1,)), (), (:))), (:))

// --- text keys and sides merge ---

#assert.eq(merge-styles((text: (weight: "bold")), (text: (fill: red))).text, (weight: "bold", fill: red))
#assert.eq(merge-styles((stroke: (bottom: red)), (stroke: (top: blue))).stroke, (bottom: red, top: blue))
// A later broad side covers the narrow ones before it.
#assert.eq(merge-styles((inset: (left: 1pt, top: 2pt)), (inset: (x: 4pt))).inset, (top: 2pt, x: 4pt))
#assert.eq(merge-styles((inset: (top: 1pt, bottom: 1pt, left: 2pt)), (inset: (y: 4pt))).inset, (left: 2pt, y: 4pt))
#assert.eq(merge-styles((inset: (left: 1pt, y: 2pt)), (inset: (rest: 4pt))).inset, (rest: 4pt))
// A later narrow side sits beside the broad one before it.
#assert.eq(merge-styles((inset: (x: 4pt)), (inset: (left: 1pt))).inset, (x: 4pt, left: 1pt))
// A whole value is every side, until a later one names some.
#assert.eq(merge-styles((stroke: 1pt), (stroke: (top: red))).stroke, (rest: 1pt, top: red))
#assert.eq(merge-styles((stroke: (top: red)), (stroke: 1pt)).stroke, 1pt)
#assert.eq(merge-styles((stroke: (top: red)), (stroke: (rest: none))).stroke, (rest: none))
// A stroke written as a dictionary is one value.
#assert.eq(merge-styles((stroke: (top: red)), (stroke: (paint: blue))).stroke, (paint: blue))
#assert.eq(merge-styles((stroke: (paint: blue)), (stroke: (top: red))).stroke, (rest: (paint: blue), top: red))
#assert.eq(merge-styles((fill: red), (align: center)), (fill: red, align: center))
// And through the index the renderer reads.
#let layered = build-index(build-spec(
  (units: (1,)),
  (
    table-style(style(text: (weight: "bold")), locations: cells-body()),
    table-style(style(text: (fill: red)), locations: cells-body()),
  ),
  (:),
))
#assert.eq(style-for(layered, "body", 0, "units").text, (weight: "bold", fill: red))

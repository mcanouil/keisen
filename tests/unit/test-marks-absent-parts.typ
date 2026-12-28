// A location selects only the cells that the table draws, so a note on a part
// the table does not have gets no mark and takes no number.

#import "../../lib.typ": *
#import "../../src/locations.typ": expand
#import "../../src/parts/marks.typ": assign-marks
#import "../../src/spec.typ": build-spec

#let data = (name: ("a", "b"), side: ("north", "south"), units: (1, 2))

// The note on the absent location comes first, so a number it took would show on
// the note after it.
#let marks(location, ..parts) = assign-marks(build-spec(
  data,
  parts.pos() + (
    table-footnote([Absent.], locations: location),
    table-footnote([Drawn.], locations: cells-body(columns: "units", rows: 0)),
  ),
  (:),
)).map(entry => entry.mark)

#let absent = (none, "1")

// --- the stub and the stubhead need a row-name column ---

#assert.eq(marks(cells-stub()), absent)
#assert.eq(marks(cells-stub(rows: 0), table-stub(group: "side")), absent)
#assert.eq(marks(cells-stubhead()), absent)
#assert.eq(marks(cells-stubhead(), table-stub(group: "side")), absent)

// --- each title row needs its own text ---

#assert.eq(marks(cells-title()), absent)
#assert.eq(marks(cells-title(parts: "title"), table-header(subtitle: [Sub])), absent)
#assert.eq(marks(cells-title(parts: "subtitle"), table-header(title: [Title])), absent)

// --- the other parts ---

#assert.eq(marks(cells-row-groups()), absent)
#assert.eq(marks(cells-column-spanners()), absent)
#assert.eq(marks(cells-summary()), absent)
#assert.eq(marks(cells-summary(columns: none), table-stub(group: "side")), absent)
#assert.eq(marks(cells-grand-summary()), absent)
#assert.eq(marks(cells-grand-summary(columns: none)), absent)
#assert.eq(marks(cells-source-notes()), absent)

// --- a location selects the drawn part of what it names ---

#let title-only = build-spec(data, (table-header(title: [Title]),), (:))
#assert.eq(expand(cells-title(), title-only), ((part: "title", row: none, column: "title"),))

#assert.eq(marks((cells-stub(), cells-column-labels(columns: "units"))), ("1", "2"))

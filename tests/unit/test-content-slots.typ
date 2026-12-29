// A title, a label, a note or a mark takes content, a string, a symbol, a
// number or none, and a serialised specification takes the same numbers.

#import "../../lib.typ": *
#import "../../src/parts/marks.typ": assign-marks
#import "../../src/spec.typ": build-spec

#set page(width: auto, height: auto, margin: 0cm)

#let plain(body) = if body == none { "" } else if body.has("text") {
  body.text
} else if body.has("children") {
  body.children.map(plain).join(default: "")
} else if body.has("child") {
  plain(body.child)
} else if body.has("body") {
  plain(body.body)
} else {
  " "
}

// The text of each cell, read from the table that Typst draws.
#let drawn(body) = {
  show table: grid => [#metadata(
    grid
      .children
      .map(child => if child.func() == table.cell { child } else { child.children })
      .flatten()
      .map(cell => plain(cell.body)),
  )<cells>]
  body
}

#let data = (name: ("Bolt",), low: ("a",), high: ("b",), units: ("c",))
#let pattern(low, high) = [#low#high]

#let filled(value) = display-table(
  data,
  table-header(title: value, subtitle: value),
  table-stub(rowname: "name", label: value),
  table-row-group(value, 0),
  table-spanner(value, "units"),
  columns-combine("range", ("low", "high"), pattern, label: value),
  columns-label(units: value),
  table-footnote(value, locations: cells-body(columns: "units", rows: 0), mark: value),
  table-source-note(value),
)

#let serialised(value) = display-table(spec: (
  kind: "display-table",
  data: ((name: "Bolt", low: "a", high: "b", units: "c"),),
  header: (title: value, subtitle: value),
  stub: (rowname: "name", label: value),
  row-groups: ((label: value, rows: 0),),
  spanners: ((label: value, columns: "units"),),
  combines: ((into: "range", from: ("low", "high"), pattern: "{1}{2}", label: value),),
  labels: (units: value),
  footnotes: ((note: value, locations: (columns: "units", rows: 0), mark: value),),
  source-notes: (value,),
))

#let expected(shown) = (
  // The title and the subtitle, the spanner row, the label row.
  ..(shown, shown),
  ..("", "", shown),
  ..(shown, shown, shown),
  // The group label, the body row with its mark, the source note, the footnote.
  shown,
  ..("Bolt", "ab", "c" + shown),
  shown,
  shown + shown,
)

#let accepted = (
  ([Text], "Text"),
  ("Text", "Text"),
  (sym.dagger, "†"),
  (2026, "2026"),
  (0, "0"),
  (1.5, "1.5"),
  (decimal("1.50"), "1.50"),
)
#let written = (("Text", "Text"), (2026, "2026"), (1.5, "1.5"))

#for (value, _) in accepted { drawn(filled(value)) }
#for (value, _) in written { drawn(serialised(value)) }

#context {
  let wanted = accepted + written
  let found = query(<cells>).slice(0, wanted.len()).map(cells => cells.value)
  for ((value, shown), cells) in wanted.zip(found) {
    assert.eq(cells, expected(shown), message: repr(value) + " drew " + repr(cells))
  }
}

// `none` is accepted in every slot.
#filled(none)

// A mark written as a number prints as the automatic one does, so two notes
// that read the same behind it share a row.
#drawn(display-table(
  data,
  table-footnote([Same.], locations: cells-body(columns: "low", rows: 0)),
  table-footnote([Same.], locations: cells-body(columns: "high", rows: 0), mark: 1),
))
#context assert.eq(
  query(<cells>).last().value,
  ("name", "low", "high", "units", "Bolt", "a1", "b1", "c", "1Same."),
)

// A note that is none draws nothing: no row in the footer, no mark, and no
// number taken from the notes after it.
#let height(..notes) = measure(display-table(data, ..notes)).height
#let units = cells-body(columns: "units", rows: 0)
#context {
  assert.eq(height(table-source-note(none)), height())
  assert.eq(height(table-footnote(none)), height())
  assert.eq(height(table-footnote(none, locations: units)), height())
  assert.eq(height(table-source-note(none), table-source-note[Note.]), height(table-source-note[Note.]))
}

#let marks = assign-marks(build-spec(
  data,
  (table-footnote(none, locations: units), table-footnote([Note.], locations: units)),
  (:),
))
#assert.eq(marks.map(entry => (entry.mark, entry.note)), (("1", [Note.]),))

// Notes with the same text and the same requested mark share one footer row.
// A note with `locations: none` is the exception, and always has its own row.

#import "../../lib.typ": *
#import "../../src/parts/marks.typ": assign-marks, footer-notes
#import "../../src/spec.typ": build-spec

#let data = (name: ("a", "b"), units: (1, 2))
#let drawn = cells-body(columns: "units", rows: 0)
#let nothing = cells-body(rows: row => row.units > 9)
#let absent = cells-row-groups()

#let footer(..notes) = {
  let footnotes = assign-marks(build-spec(data, notes.pos(), (:)))
  footer-notes(footnotes).map(entry => (entry.mark, entry.note))
}

#let same(..arguments) = table-footnote([Same.], ..arguments)

// --- a marked note takes in a copy that selects no cell ---

#for empty in (nothing, absent, ()) {
  assert.eq(footer(same(locations: drawn), same(locations: empty)), (
    ("1", [Same.]),
  ))
  assert.eq(footer(same(locations: empty), same(locations: drawn)), (
    ("1", [Same.]),
  ))
}
#assert.eq(
  footer(same(locations: drawn, mark: [†]), same(
    locations: nothing,
    mark: [†],
  )),
  (([†], [Same.]),),
)

// --- copies that select no cell print once, unmarked ---

#assert.eq(footer(same(locations: nothing), same(locations: absent)), (
  (none, [Same.]),
))

// The shared row stands where the first copy was written.
#assert.eq(
  footer(
    same(locations: nothing),
    table-footnote[Other.],
    same(locations: absent),
  ),
  ((none, [Same.]), (none, [Other.])),
)

// `mark: none` is a requested mark too.
#assert.eq(
  footer(same(locations: drawn, mark: none), same(
    locations: nothing,
    mark: none,
  )),
  ((none, [Same.]),),
)

// --- a lone note that selects no cell stays ---

#assert.eq(footer(same(locations: nothing)), ((none, [Same.]),))

// --- a copy with no locations keeps its own row ---

#assert.eq(footer(same(locations: drawn), same()), (
  ("1", [Same.]),
  (none, [Same.]),
))
#assert.eq(footer(same(locations: nothing), same()), (
  (none, [Same.]),
  (none, [Same.]),
))
#assert.eq(footer(same(), same(locations: nothing)), (
  (none, [Same.]),
  (none, [Same.]),
))

// --- different requested marks stay apart ---

#assert.eq(
  footer(same(locations: drawn, mark: [†]), same(locations: nothing)),
  (([†], [Same.]), (none, [Same.])),
)
// The mark asked for counts, not the mark printed: `auto` prints as "1" here.
#assert.eq(
  footer(same(locations: drawn), same(locations: nothing, mark: "1")),
  (("1", [Same.]), (none, [Same.])),
)
#assert.eq(
  footer(same(locations: nothing, mark: [†]), same(
    locations: nothing,
    mark: [‡],
  )),
  ((none, [Same.]), (none, [Same.])),
)

// --- a note position counts the footer rows as drawn ---

// Three notes are written and two rows are printed, so `notes: 1` is the second
// row on the page.
#let plain(body) = if body.has("text") {
  body.text
} else if body.has("children") {
  body.children.map(plain).join()
} else if body.has("child") {
  plain(body.child)
} else if body.has("body") {
  plain(body.body)
} else {
  " "
}

#show table: grid => {
  let footer = grid.children.find(child => child.func() == table.footer)
  [#metadata(footer.children.map(cell => (
    plain(cell.body),
    cell.fill,
  )))<footer>]
  grid
}

#display-table(
  data,
  same(locations: drawn),
  same(locations: nothing),
  table-footnote[Other.],
  table-style(style(fill: aqua), locations: cells-footnotes(notes: 1)),
)

#context assert.eq(
  query(<footer>).map(found => found.value),
  ((("1Same.", none), ("Other.", aqua)),),
)

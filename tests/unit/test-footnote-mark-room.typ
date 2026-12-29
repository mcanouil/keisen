// A column that is not start-aligned keeps room for its widest footnote mark, so
// every value ends at the same place whichever cells carry a mark.

#import "/lib.typ": *

#set page(width: auto, height: auto, margin: 8pt)

#let data = (name: ("a", "b", "c"), count: (-5, 1234, 27))

#let note(..locations) = table-footnote(
  [N.],
  mark: "*",
  locations: locations.pos(),
)
#let long-note(..locations) = table-footnote(
  [N.],
  mark: "††",
  locations: locations.pos(),
)

#let formats = (
  plain: (),
  number: (format-number("count", decimals: 0),),
  currency: (format-currency("count", position: end, decimals: 0),),
  percent: (format-percent("count", scale: 1, decimals: 0),),
  compact: (format-number("count", compact: true, decimals: 0),),
  parentheses: (format-number("count", decimals: 0, negative: "parentheses"),),
)

#let total = grand-summary-rows(
  functions: (Total: aggregate-sum),
  columns: ("count",),
)

// Where each run of digits, and each summary label, ends.
#let placed(key, body) = [
  #show regex("[0-9]([0-9\s.,]*[0-9])?|Total"): it => {
    it
    box(context [#metadata(here().position().x)<end>])
  }
  #body
  #metadata(none)#label(key)
]

#let ends(key) = {
  let after = query(label(key)).first().location()
  query(selector(<end>).before(after)).map(entry => entry.value)
}

#let same(found) = found.all(x => calc.abs((x - found.first()).pt()) < 0.01)

#for (key, format) in formats {
  placed(key, display-table(
    data,
    ..format,
    total,
    note(cells-body(columns: "count", rows: 1)),
    long-note(cells-grand-summary(columns: "count")),
  ))
}

// A stub at the end edge is a column like any other: its cells, its summary
// labels and its stubhead.
#placed("stub", display-table(
  (name: ("10", "2000", "3"), count: data.count),
  table-stub(rowname: "name", label: [Total]),
  columns-align(end, columns: "name"),
  total,
  note(cells-stub(rows: 0), cells-stubhead()),
))

// The values of one column, then those of the stub.
#context {
  let seen = 0
  for key in formats.keys() {
    let found = ends(key).slice(seen)
    seen += found.len()
    // Three rows, the summary label and the total.
    let values = found.enumerate().filter(((i, x)) => i != 3).map(((i, x)) => x)
    assert.eq(values.len(), 4, message: key + ": " + repr(found))
    assert(same(values), message: key + ": " + repr(found))
  }
  let found = ends("stub").slice(seen)
  // Per row, the stub and the value; then the summary label and the total. The
  // stubhead comes first.
  let stub = (found.at(0), found.at(1), found.at(3), found.at(5), found.at(7))
  let values = (found.at(2), found.at(4), found.at(6), found.at(8))
  assert(same(stub), message: "stub: " + repr(found))
  assert(same(values), message: "stub values: " + repr(found))
}

// The table is as wide whichever cell carries the mark.
#context {
  let width(..location) = {
    measure(display-table(
      data,
      table-stub(rowname: "name"),
      columns-align(end, columns: "name"),
      total,
      note(..location),
    )).width
  }
  for (first, others) in (
    (
      cells-body(columns: "count", rows: 0),
      (
        cells-body(columns: "count", rows: 1),
        cells-grand-summary(columns: "count"),
        cells-column-labels(columns: "count"),
      ),
    ),
    (
      cells-stub(rows: 0),
      (
        cells-stub(rows: 1),
        cells-stubhead(),
        cells-grand-summary(columns: none),
      ),
    ),
  ) {
    for other in others {
      assert.eq(width(other), width(first), message: repr(other))
    }
  }
}

// A centred column keeps the same room.
#context {
  let width(row) = {
    measure(display-table(
      data,
      columns-align(center, columns: "count"),
      note(cells-body(columns: "count", rows: row)),
    )).width
  }
  assert.eq(width(0), width(1))
}

// A start-aligned column does not grow: a mark on a short value takes the space
// that the widest one leaves.
#context {
  let table(..more) = {
    measure(display-table(
      data,
      columns-align(start, columns: "count"),
      ..more,
    )).width
  }
  assert.eq(table(note(cells-body(columns: "count", rows: 0))), table())
  let stubbed = (table-stub(rowname: "name"), total)
  assert.eq(table(..stubbed, note(cells-stub(rows: 0))), table(..stubbed))
}

// A fixed column takes the room from its own width, and keeps its rows in one
// line where the widest value and the mark fit.
#context {
  let size(..more) = measure(display-table(
    data,
    columns-width((count: 6em)),
    ..more,
  ))
  let marked = size(note(cells-body(columns: "count", rows: 0)))
  let beside = size(note(cells-body(columns: "name", rows: 0)))
  assert.eq(marked.width, beside.width)
  assert.eq(marked.height, beside.height)
}

// A mark adds no line to a combined cell, or to a cell that holds a block, and
// neither does the room that the other cells of the column keep.
#context {
  let height(mark-on) = {
    measure(display-table(
      (a: (2.31, 11.84), e: (0.12, 0.41), art: (block(width: 1em, height: 1em),) * 2),
      format-number(("a", "e")),
      columns-combine("a", ("a", "e"), (a, e) => [#a ± #e]),
      columns-align(center, columns: "art"),
      table-header(title: [T]),
      table-source-note([S.]),
      note(mark-on),
    )).height
  }
  let elsewhere = height(cells-source-notes())
  for location in (
    cells-body(columns: "a", rows: 0),
    cells-column-labels(columns: "a"),
    cells-column-labels(columns: "art"),
  ) {
    assert(calc.abs((height(location) - elsewhere).pt()) < 1, message: repr(location))
  }
}

// Right to left, the room is on the left, which is the end edge there.
#[
  #set text(lang: "he")
  #placed("mirrored", display-table(data, total, note(
    cells-body(columns: "count", rows: 1),
  )))
]

#context {
  let found = ends("mirrored").slice(ends("stub").len()).enumerate()
  let values = found.filter(((i, x)) => i != 3).map(((i, x)) => x)
  assert(same(values), message: "mirrored: " + repr(found))
}

// A note given twice shows one mark, so the column keeps room for one.
#context {
  let same = note(cells-body(columns: "count", rows: 1))
  let size(..more) = measure(display-table(data, ..more))
  assert.eq(size(same, same), size(same))
}

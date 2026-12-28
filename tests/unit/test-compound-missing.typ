// A row that lacks a value keeps its other values in line when its pattern
// drops the gap. The pattern is called once more for that row, with a marker
// for each number and the row's own content for the rest.

#import "../../lib.typ": columns-combine, display-table, format-number, substitute-missing
#import "../../src/parts/summaries.typ": summary-values
#import "../../src/render/layout.typ": align-cell, column-cells, metrics
#import "../../src/spec.typ": build-spec

#let data = (e: (12.25, 3.5, 100.1), s: (0.5, none, 1.25))
#let build(pattern, ..extra) = build-spec(
  data,
  (
    format-number("e"),
    format-number("s", rows: row => row.s != none),
    ..extra.pos(),
    columns-combine("est", ("e", "s"), pattern),
  ),
  (:),
)
#let cells(pattern, ..extra) = column-cells(build(pattern, ..extra)).first()
#let values(cell) = cell.pieces.filter(piece => piece.kind == "value").map(piece => piece.index)

// --- the split of a row ---

// A pattern that drops the gap, unsubstituted and substituted.
#let dropped = cells((e, s) => if s == [] { e } else [#e (#s)])
#assert.eq(dropped.map(cell => cell.kind), ("compound",) * 3)
#assert.eq(dropped.map(values), ((0, 1), (0,), (0, 1)))
#assert.eq(dropped.map(cell => cell.full), (true, false, true))
#let dashed = cells((e, s) => if s == [--] { e } else [#e (#s)], substitute-missing("s", replacement: [--]))
#assert.eq(dashed.map(values), ((0, 1), (0,), (0, 1)))

// A row with no number left in it keeps its own content.
#assert.eq(type(cells((e, s) => if s == [] [none] else [#e (#s)]).at(1)), content)

// A pattern that writes the row in another order keeps its own content there.
#let three = column-cells(build-spec(
  (a: (1, 1), b: (2, 2), c: (3, none)),
  (
    format-number(("a", "b")),
    format-number("c", rows: 0),
    columns-combine("all", ("a", "b", "c"), (a, b, c) => if c == [] [#b #a] else [#a #b #c]),
  ),
  (:),
)).first()
#assert.eq(type(three.last()), content)

// --- the layout of a row ---

// Two widths or places that differ by rounding alone.
#let near(one, other) = calc.abs((one - other).pt()) < 0.01

// Every row is a run of the same width as the first, in its cell's text style.
#let one-width(spec, text-style: (part, row, name) => none) = {
  let built = column-cells(spec)
  let metric = metrics(spec, built, summary-values(spec), text-style: text-style).first()
  let widths = built.first().enumerate().map(((row, cell)) => {
    let style = text-style("body", row, "est")
    let body = align-cell(cell, metric)
    measure(if style == none { body } else { text(..style, body) }).width
  })
  assert(widths.all(width => near(width, widths.first())), message: repr(widths))
}

#let drops = build((e, s) => if s == [] { e } else [#e (#s)])
#context one-width(drops)

// A bold row that lacks a value.
#let bold(part, row, name) = if part == "body" and row == 1 { (weight: "bold") }
#context one-width(drops, text-style: bold)

// The element around a value can differ in the row that lacks one, and its
// digits are measured inside that element.
#context {
  let spec = build-spec(
    (e: (12.25, 100.5), s: (0.5, none)),
    (
      format-number("e"),
      format-number("s", rows: 0),
      columns-combine("est", ("e", "s"), (e, s) => if s == [] { strong(e) } else [#e (#s)]),
    ),
    (:),
  )
  one-width(spec)
  let metric = metrics(spec, column-cells(spec), summary-values(spec)).first()
  assert.eq(metric.pieces.first().number.integer, measure(strong[100]).width)
}

// Text at the start of a row, where the first value is missing.
#context one-width(build-spec(
  (e: (12.25, none, 100.1), s: (0.5, 0.75, 1.25)),
  (
    format-number("e", rows: row => row.e != none),
    format-number("s"),
    columns-combine("est", ("e", "s"), (e, s) => if e == [] [(#s)] else [#e (#s)]),
  ),
  (:),
))

// Text too long for the space the gap leaves widens nothing: the row keeps its
// own content, and the metrics are those of a column that drops the gap.
#context {
  let spec = build((e, s) => if s == [] [#e with a very long explanatory note] else [#e (#s)])
  let built = column-cells(spec)
  let metric = metrics(spec, built, summary-values(spec)).first()
  assert.eq(metric, metrics(drops, column-cells(drops), summary-values(drops)).first())
  let long = built.first().at(1)
  assert.eq(measure(align-cell(long, metric)).width, measure(long.real).width)
}

// --- the place of a value on the page ---

// A mark the pattern writes gives the place where the text beside it starts.
#let mark = [#metadata(none)<mark>]
#let places(label) = query(label).map(found => found.location().position().x)

// The text after a value starts at the same place in every row, since the values
// before it have the same width: the row that lacks an error is in line.
#display-table(
  (e: (2.5, 3.5, 100.1), s: (0.5, none, 1.25)),
  format-number("e"),
  format-number("s", rows: row => row.s != none),
  columns-combine("est", ("e", "s"), (e, s) => if s == [] [#e#mark] else [#e#mark (#s)]),
)
#context {
  let found = places(<mark>)
  assert(found.all(place => near(place, found.first())), message: repr(found))
}

// A value that is not a number starts right after the text before it. The mark
// is at the start of that text, so the value is one width of the text further.
#let before = [#metadata(none)<before>]
#display-table(
  (e: (2.5, 3.5), s: (100.25, none)),
  format-number("e"),
  format-number("s", rows: 0),
  substitute-missing("s", replacement: [#metadata(none)<gap>n.e.]),
  columns-combine("est", ("e", "s"), (e, s) => [#e#before (#s)]),
)
#context {
  let start = places(<before>).last() + measure([~(]).width
  assert(near(places(<gap>).first(), start), message: repr((places(<gap>), start)))
}

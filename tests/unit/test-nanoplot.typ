// The shared domain is the whole justification for a nanoplot, so these fix
// where it comes from: the column being formatted, never an argument the caller
// has to keep in step with it.

#import "../../lib.typ": (
  aggregate-count, format-nanoplot, grand-summary-rows, nanoplot-bar, nanoplot-line, nanoplot-points,
  nanoplot-value-bar, table-stub,
)
#import "../../src/format/apply.typ": apply-formats, nanoplot-columns
#import "../../src/format/nanoplot.typ": nanoplot-cell, series-of, shared-domain, values-of
#import "../../src/format/renderers.typ": _fractions, _marked, _position
#import "../../src/parts/summaries.typ": summary-values
#import "../../src/spec.typ": build-spec

#let trends = (
  (1.0, 1.2, 1.1, 1.4, 1.8, 2.1),
  (2.0, 1.8, 1.6, 1.5, 1.2, 0.9),
  (1.5, 1.5, 1.6, 1.5, 1.7, 1.6),
)

#let line = nanoplot-line()

// The domain spans every reading in the column, not each cell's own range.
#assert.eq(line.kind, "nanoplot-renderer")
#assert.eq(line.axis, none)
#assert.eq((line.readings)((1, none, 2.5)), (1.0, 2.5))
#assert.eq(shared-domain(trends, line.readings), (0.9, 2.1))
#assert.eq(shared-domain(trends, line.readings, given: (0, 3)), (0, 3))
#assert.eq(shared-domain((), line.readings), none)
#assert.eq(shared-domain(((),), line.readings), none)

// Decimals and integers are readings like any other.
#assert.eq(shared-domain(((1, decimal("2.5")),), line.readings), (1.0, 2.5))

// Values that are not readings are skipped rather than refused: a gap in a
// series is a gap, and substitute-missing has already had its chance.
#assert.eq(shared-domain(((1.0, none, 3.0),), line.readings), (1.0, 3.0))

#let directive = format-nanoplot("trend", plot: line)
#assert.eq(directive.kind, "format")
#assert.eq(directive.columns, "trend")
#assert.eq(directive.rows, auto)

// The directive carries its options rather than a closure built over values the
// caller supplied, which is what lets the column decide the domain.
#assert.eq(directive.nanoplot.plot, line)
#assert.eq(directive.nanoplot.domain, auto)
#assert("values" not in directive)

// A renderer reads records as well as numbers, so its draw and its readings
// read the value the same way: readings alone would leave the cell blank.
#let records = ((salary: 30000, pct: 10), (salary: 52000, pct: 70))
#let salaries(value) = if type(value) == array { value.map(record => float(record.salary)) } else { () }
#let by-salary = line + (
  readings: salaries,
  draw: (value, domain: none, width: 4em, height: 0.8em) => (line.draw)(
    salaries(value),
    domain: domain,
    width: width,
    height: height,
  ),
)
#assert.eq(shared-domain((records, ((salary: 41000, pct: 5),)), by-salary.readings), (30000.0, 52000.0))
#let record-cells = apply-formats(
  ((cell: records), (cell: none), (cell: ())),
  (format-nanoplot("cell", plot: by-salary),),
  "cell",
)
#assert.eq(type(record-cells.first()), content)
#assert.ne(record-cells.first(), box(width: 4em, height: 0.8em, baseline: 15%, box(width: 4em, height: 0.8em)))
#assert.eq(record-cells.slice(1), ([], []))

// A nanoplot column formats from the column it names. Passing another column's
// readings is not merely reported: there is nowhere left to pass them.
#let rows = trends.enumerate().map(((index, series)) => (trend: series, other: (0.0, 100.0), _index: index))
#let cells = apply-formats(rows, (directive,), "trend")
#assert.eq(cells.len(), 3)
#for cell in cells { assert.eq(type(cell), content) }

// An explicit domain still wins, since a column is sometimes read against a
// scale that is not its own.
#let fixed = format-nanoplot("trend", plot: line, domain: (0, 10))
#assert.eq(fixed.nanoplot.domain, (0, 10))

// A cell holding no readings draws nothing rather than an empty box of ink.
#assert.eq(nanoplot-cell(directive.nanoplot, (0.9, 2.1), 4em)(()), [])
#assert.eq(nanoplot-cell(directive.nanoplot, (0.9, 2.1), 4em)(none), [])

#assert.eq(nanoplot-columns((directive,), ("trend", "other")), ("trend",))
#assert.eq(nanoplot-columns((), ("trend",)), ())

// A summary over every column leaves the nanoplots out rather than aggregating
// arrays: `aggregate-count` would otherwise happily count them and hand the
// total to a renderer. Naming the column instead is an error, pinned in
// tests/expect-fail/nanoplot-summarised.typ.
#let summarised = build-spec(
  (asset: ("Equities", "Bonds"), trend: trends.slice(0, 2), weight: (0.62, 0.31)),
  (
    table-stub(rowname: "asset"),
    format-nanoplot("trend", plot: line),
    grand-summary-rows(functions: (Total: aggregate-count)),
  ),
  (:),
)
#let totals = summary-values(summarised).grand.first().values
#assert.eq(totals.keys(), ("weight",))

// Every renderer draws at the sparkline height the design asks for, which the
// gribouille versions could not: they refused a canvas below half a centimetre.
#for renderer in (nanoplot-line(), nanoplot-bar(), nanoplot-points()) {
  let plot = renderer.draw
  assert.eq(type(plot((1.0, 2.0, 1.5), domain: (1.0, 2.0), width: 4em, height: 0.8em)), content)
  // A flat series has no span to divide by, and a single reading no line to
  // draw; both draw something rather than failing.
  assert.eq(type(plot((2.0, 2.0, 2.0), domain: (2.0, 2.0), width: 4em, height: 0.8em)), content)
  assert.eq(type(plot((2.0,), domain: (2.0, 2.0), width: 4em, height: 0.8em)), content)
  assert.eq(type(plot((), width: 4em, height: 0.8em)), content)
  // A renderer called by hand, outside format-nanoplot, has no shared domain.
  assert.eq(type(plot((1.0, 2.0, 1.5), width: 4em, height: 0.8em)), content)
}

// A gap the bars can be drawn with is read whether or not there are bars, so an
// empty series draws the same empty box as any other empty series.
// tests/expect-fail/ holds the refusals, one per series: whether a gap is usable
// does not depend on the data.
#assert.eq((nanoplot-bar(gap: 30%).draw)((), width: 4em, height: 0.8em), box(width: 4em, height: 0.8em))

// A gap keeps its place in the series, so the readings after it do not move.
#assert.eq(series-of((1, none, 3, float.nan, 5)), (1.0, none, 3.0, none, 5.0))
#assert.eq(values-of((1, none, 3, float.nan, 5)), (1.0, 3.0, 5.0))
#assert.eq(series-of(none), ())
#let across(series) = _fractions(series, 1.0, 5.0).map(point => if point != none { point.first() })
#let full = across((1.0, 2.0, 3.0, 5.0))
#assert.eq(across((1.0, none, 3.0, 5.0)), (full.at(0), none, full.at(2), full.at(3)))

// A renderer written in a document may return NaN, which is a gap and no part
// of the domain.
#assert.eq(shared-domain((none,), value => (1.0, float.nan, 3.0)), (1.0, 3.0))
#assert.eq(nanoplot-cell(directive.nanoplot, (0.9, 2.1), 4em)((float.nan, none)), [])
#assert.eq((nanoplot-value-bar().readings)(float.nan), ())

// Each mark stays whole inside the plot box: a fraction of 0 or 1 sits the
// inset away from the edge, and the middle stays in the middle.
#context {
  let at(fraction) = _position(fraction, 40pt, 8pt, 2pt)
  assert.eq(at((0.0, 0.0)), (2pt, 2pt))
  assert.eq(at((1.0, 1.0)), (38pt, 6pt))
  assert.eq(at((0.5, 0.5)), (20pt, 4pt))
  // An inset larger than half the box does not turn the plot upside down.
  assert.eq(_position((0.0, 0.0), 40pt, 8pt, 5pt), (5pt, 4pt))
  assert.eq(_position((1.0, 1.0), 40pt, 8pt, 5pt), (35pt, 4pt))
}

// Gaps get no mark, and neither does a reading outside an explicit domain.
#assert.eq(
  _marked(_fractions((1.0, none, 9.0, 5.0, 0.0), 1.0, 5.0)),
  ((0.0, 1.0), (0.75, 0.0)),
)

// A summary can sit above the rows it covers: the plan places it there, and the
// marks follow it, while its position among the summaries stays the one the
// directives give.

#import "../../lib.typ": aggregate-mean, aggregate-sum, cells-body, cells-grand-summary, cells-summary, grand-summary-rows, summary-rows, table-footnote, table-stub
#import "../../src/parts/marks.typ": assign-marks, marks-for
#import "../../src/parts/summaries.typ": summary-positions
#import "../../src/render/plan.typ": build-plan
#import "../../src/spec.typ": build-spec

#let data = (g: ("n", "n", "s"), l: ("a", "b", "c"), x: (1, 2, 3))
#let directives = (
  table-stub(rowname: "l", group: "g"),
  summary-rows(functions: (Mean: aggregate-mean)),
  summary-rows(functions: (Total: aggregate-sum), side: top),
  grand-summary-rows(functions: (All: aggregate-sum), side: top),
)
#let spec = build-spec(data, directives, (:))
#let rows = build-plan(spec).rows.map(entry => (entry.part, entry.source))
#assert.eq(rows, (
  ("labels", none),
  ("grand-summary", 0),
  ("group", 0),
  ("summary", (group: 0, row: 1)),
  ("body", 0),
  ("body", 1),
  ("summary", (group: 0, row: 0)),
  ("group", 1),
  ("summary", (group: 1, row: 1)),
  ("body", 2),
  ("summary", (group: 1, row: 0)),
))

// Every entry carries its side, `bottom` unless a summary asks for the top.
#assert.eq(
  build-plan(spec).rows.map(entry => entry.side),
  (bottom, top, bottom, top, bottom, bottom, bottom, bottom, top, bottom, bottom),
)

// Positions count in directive order, one for each function.
#assert.eq(summary-positions(spec.summaries, top), (1,))
#assert.eq(summary-positions(spec.summaries, bottom), (0,))
#assert.eq(summary-positions((), top), ())

// A grand summary on top also comes before the rows that no group claims.
#let unclaimed = build-plan(build-spec(
  (x: (1, 2)),
  (grand-summary-rows(functions: (All: aggregate-sum), side: top),),
  (:),
)).rows
#assert.eq(unclaimed.map(entry => entry.part), ("labels", "grand-summary", "body", "body"))

// Marks follow the rendered rows, so a summary on top is numbered first.
#let footnotes = assign-marks(build-spec(
  data,
  directives + (
    table-footnote([Mean.], locations: cells-summary(groups: "n", rows: "Mean", columns: "x")),
    table-footnote([Body.], locations: cells-body(rows: 0, columns: "x")),
    table-footnote([Total.], locations: cells-summary(groups: "n", rows: "Total", columns: "x")),
    table-footnote([All.], locations: cells-grand-summary(columns: "x")),
  ),
  (:),
))
#assert.eq(marks-for(footnotes, "grand-summary", 0, "x"), ("1",))
#assert.eq(marks-for(footnotes, "summary", (group: 0, row: 1), "x"), ("2",))
#assert.eq(marks-for(footnotes, "body", 0, "x"), ("3",))
#assert.eq(marks-for(footnotes, "summary", (group: 0, row: 0), "x"), ("4",))

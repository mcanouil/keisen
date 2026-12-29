// A substitution reaches a summary cell by the rule of a body cell: of two that
// match, the last one wins. A cell in a column that its summary does not cover
// has no value at all, so it stays blank and takes no substitution. A value that
// a substitution replaces is not shown, so it must not change the decimal metrics
// of its column.

#import "../../src/format/apply.typ": apply-formats
#import "../../src/parts/stub.typ": table-stub
#import "../../src/parts/substitutions.typ": substitute-missing, substitute-zero
#import "../../src/parts/summaries.typ": aggregate-sum, grand-summary-rows, summary-rows, summary-values
#import "../../src/render/layout.typ": column-cells, metrics, summarised
#import "../../lib.typ": display-table, format-number
#import "../../src/spec.typ": build-spec

#let data = (product: ("Bolt", "Nut"), gap: (none, none), change: (0, 0))

#let substitutions = (
  substitute-missing(auto, replacement: [first]),
  substitute-missing("gap", replacement: [last]),
  substitute-zero(auto, replacement: [first]),
  substitute-zero("change", replacement: [last]),
)

#let spec = build-spec(
  data,
  (table-stub(rowname: "product"), grand-summary-rows(functions: (Total: aggregate-sum))) + substitutions,
  (:),
)
#let total = summary-values(spec).grand.first()

#for name in ("gap", "change") {
  let body = apply-formats(spec.data, spec.formats, name, substitutions: spec.substitutions)
  assert.eq(body.first(), [last])
  assert.eq(summarised(spec, total, name, none), body.first())
}

// --- a column that the summary does not cover ---

#let sparse = (
  product: ("Bolt", "Nut"),
  group: ("Metal", "Metal"),
  region: ("North", "South"),
  units: (10, 20),
  gap: (none, none),
)

// The cells of the first summary row, by column.
#let cells(directive) = {
  let spec = build-spec(
    sparse,
    (table-stub(rowname: "product", group: "group"), directive, substitute-missing(auto)),
    (:),
  )
  let values = summary-values(spec)
  let entry = (values.groups.flatten() + values.grand).first()
  name => summarised(spec, entry, name, none)
}

#let total(rows, ..arguments) = rows(functions: (Total: aggregate-sum), ..arguments)

#for (rows, side) in (
  (grand-summary-rows, bottom),
  (grand-summary-rows, top),
  (summary-rows, bottom),
  (summary-rows, top),
) {
  let cell = cells(total(rows, columns: ("units", "gap"), side: side))
  assert.eq(cell("region"), [])
  assert.eq(cell("units"), [30])
  // An aggregate over missing values only is covered, and returns none.
  assert.eq(cell("gap"), [--])
}

// A predicate covers only the columns that it answers true for.
#let predicate = cells(total(grand-summary-rows, columns: name => name == "units"))
#assert.eq(predicate("region"), [])
#assert.eq(predicate("gap"), [])
#assert.eq(predicate("units"), [30])

// An aggregate that returns none for a column with values takes the replacement.
#let nothing = cells(grand-summary-rows(functions: (Total: values => none), columns: "units"))
#assert.eq(nothing("units"), [--])
#assert.eq(nothing("region"), [])

// --- a hidden value adds nothing to the metrics ---

#let figures = (group: ("A", "A"), name: ("a", "b"), x: (5, -5), y: (1.5, 2.5))

#let build(..directives) = build-spec(
  figures,
  (table-stub(rowname: "name", group: "group"), format-number("x", decimals: 0)) + directives.pos(),
  (:),
)

// The metrics of `x`, the first column of both tables below. Call in a context.
#let metric-of(spec) = metrics(spec, column-cells(spec), summary-values(spec)).first()

#let first-total(spec) = {
  let values = summary-values(spec)
  (values.groups.flatten() + values.grand).first()
}

// The total is zero and has more decimals than the body. The second total
// returns NaN, which no formatter accepts.
#let cases = (
  (aggregate: aggregate-sum, substitute: substitute-zero("x", replacement: [none left])),
  (aggregate: values => float.nan, substitute: substitute-missing("x", replacement: [none left])),
)

#context {
  for (aggregate, substitute) in cases {
    let plain = metric-of(build(substitute))
    for (rows, side) in (
      (grand-summary-rows, bottom),
      (grand-summary-rows, top),
      (summary-rows, bottom),
      (summary-rows, top),
    ) {
      let spec = build(
        rows(functions: (Total: aggregate), columns: "x", format: format-number(auto, decimals: 4), side: side),
        substitute,
      )
      assert.eq(summarised(spec, first-total(spec), "x", none), [none left])
      assert.eq(metric-of(spec), plain)
    }
  }
}

// A column that the summary does not cover has a blank cell, which adds nothing.
#context {
  let substitute = substitute-missing(auto)
  let spec = build(
    grand-summary-rows(functions: (Total: aggregate-sum), columns: "y", format: format-number(auto, decimals: 4)),
    substitute,
  )
  assert.eq(summarised(spec, first-total(spec), "x", none), [])
  assert.eq(metric-of(spec), metric-of(build(substitute)))
}

// The whole table compiles when a total is NaN and has a replacement.
#display-table(
  figures,
  format-number("x", decimals: 0),
  grand-summary-rows(functions: (Total: values => float.nan), columns: "x", format: format-number(auto, decimals: 4)),
  substitute-missing("x"),
)

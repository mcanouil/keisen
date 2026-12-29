// A substitution reaches a summary cell by the rule of a body cell: of two that
// match, the last one wins. A cell in a column that its summary does not cover
// has no value at all, so it stays blank and takes no substitution.

#import "../../src/format/apply.typ": apply-formats
#import "../../src/parts/stub.typ": table-stub
#import "../../src/parts/substitutions.typ": substitute-missing, substitute-zero
#import "../../src/parts/summaries.typ": aggregate-sum, grand-summary-rows, summary-rows, summary-values
#import "../../src/render/layout.typ": summarised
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

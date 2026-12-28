// A substitution reaches a summary cell by the rule of a body cell: of two that
// match, the last one wins.

#import "../../src/format/apply.typ": apply-formats
#import "../../src/parts/stub.typ": table-stub
#import "../../src/parts/substitutions.typ": substitute-missing, substitute-zero
#import "../../src/parts/summaries.typ": aggregate-sum, grand-summary-rows, summary-values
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

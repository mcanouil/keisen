// Aggregations keep the precision the formatters promise, accept the inputs
// they accept, and honour the selectors they advertise.

#import "../../src/spec.typ": build-spec
#import "../../src/render/plan.typ": build-plan
#import "../../src/parts/stub.typ": table-stub
#import "../../src/parts/summaries.typ": (
  aggregate-count, aggregate-max, aggregate-mean, aggregate-median, aggregate-min, aggregate-sum, summary-rows,
  summary-values,
)

// --- decimals stay decimals where no arithmetic forces otherwise ---

#assert.eq(aggregate-max((decimal("12345678901234567890.12"), decimal("1"))), decimal("12345678901234567890.12"))
#assert.eq(aggregate-min((decimal("0.1"), decimal("0.2"))), decimal("0.1"))
#assert.eq(aggregate-sum(("0.1", "0.1", "0.1")), decimal("0.3"))

// --- numeric strings aggregate as readily as they format ---

#assert.eq(aggregate-sum(("10", "20")), decimal("30"))

#for past in (1e30, "1e30", "1e-40", 1.2345678901234567e-15) {
  let values = (1, 2, past)
  let number = float(past)
  let sorted = (1.0, 2.0, number).sorted()
  let results = (
    (aggregate-sum(values), 1.0 + 2.0 + number),
    (aggregate-mean(values), (1.0 + 2.0 + number) / aggregate-count(values)),
    (aggregate-min(values), sorted.first()),
    (aggregate-max(values), sorted.last()),
    (aggregate-median(values), sorted.at(1)),
  )
  for (result, expected) in results {
    assert.eq(type(result), float)
    assert.eq(result, expected)
  }
}

#assert.eq(aggregate-sum((1e30, "2e30")), 1e30 + 2e30)
#assert.eq(aggregate-min(("1e-40", "2e-40")), 1e-40)

#let identifier = "123456789012345678901234567890"
#let skipped = (none, "", float.nan, "n.e.", true, float.inf, identifier)

#assert.eq(aggregate-sum((1e30,) + skipped), 1e30)
#assert.eq(aggregate-mean((1e30,) + skipped), 1e30)
#assert.eq(aggregate-sum((1, "2.5") + skipped), decimal("3.5"))
#assert.eq(aggregate-max(skipped), none)

#let big = decimal("70000000000000000000000000000")
#let largest = decimal("79228162514264337593543950335")

#assert.eq(type(aggregate-sum((big, big))), float)
#assert.eq(aggregate-sum((big, big)), float(big) + float(big))
#assert.eq(aggregate-sum((-big, -big)), -float(big) - float(big))
#assert.eq(type(aggregate-sum((big, big, -big))), float)
#assert.eq(aggregate-sum((big, big, -big)), float(big) + float(big) - float(big))
#assert.eq(type(aggregate-sum((big, -big, big))), decimal)
#assert.eq(aggregate-sum((big, -big, big)), big)
#assert.eq(type(aggregate-sum((largest, 1))), float)
#assert.eq(aggregate-sum((0, largest)), largest)

// --- count counts values, of whatever type ---

#assert.eq(aggregate-count(("Bolt", "Nut")), 2)
#assert.eq(aggregate-count((1, none, "")), 1)

// --- a groups selector narrows the rows it produces ---

#let spec = build-spec(
  (product: ("a", "b"), region: ("North", "South"), units: (1, 2)),
  (
    table-stub(rowname: "product", group: "region"),
    summary-rows(functions: (Subtotal: aggregate-sum), groups: ("North",)),
  ),
  (:),
)

#assert.eq(summary-values(spec).groups.at(0).len(), 1)
#assert.eq(summary-values(spec).groups.at(1).len(), 0)

// The plan agrees, so South gets no summary row at all.
#assert.eq(
  build-plan(spec).rows.map(entry => entry.part),
  ("labels", "group", "body", "summary", "group", "body"),
)

// --- a numeric group selector matches the label it names ---

// Group labels are strings, since group-by stringifies the column. The location
// DSL coerces numbers the same way, and the two must agree.
#import "../../src/locations.typ": cells-row-groups, expand
#import "../../src/parts/summaries.typ": directives-for

#let numeric = build-spec(
  (name: ("a", "b"), year: (2023, 2024), units: (1, 2)),
  (
    table-stub(rowname: "name", group: "year"),
    summary-rows(functions: (Subtotal: aggregate-sum), groups: 2023),
  ),
  (:),
)

#assert.eq(expand(cells-row-groups(groups: 2023), numeric).len(), 1)
#assert.eq(directives-for(numeric.summaries, "2023").len(), 1)
#assert.eq(directives-for(numeric.summaries, "2024").len(), 0)
#assert.eq(summary-values(numeric).groups.at(0).len(), 1)
#assert.eq(summary-values(numeric).groups.at(1).len(), 0)

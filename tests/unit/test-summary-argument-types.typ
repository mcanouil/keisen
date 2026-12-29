// The type checks of the summary arguments refuse no type that works.

#import "../../lib.typ": *

#let values = (1, 2, 3, 10)

// A probability is any number.
#assert.eq(aggregate-quantile(0)(values), 1)
#assert.eq(aggregate-quantile(0.5)(values), 2.5)
#assert.eq(aggregate-quantile(decimal("0.5"))((7,)), 7)
#assert.eq(aggregate-quantile(decimal("0.5"))(values), 2.5)
#assert.eq(aggregate-quantile(decimal("0.25"))(values), 1.75)

// The range is checked where the aggregation runs, so one that never runs
// compiles.
#let _ = (aggregate-quantile(1.5), aggregate-quantile(float.nan))

// A function, a type, which Typst calls as its constructor, and no function at
// all.
#let data = (units: values)
#display-table(data, grand-summary-rows(functions: (
  Total: aggregate-sum,
  Rounded: calc.round.with(digits: 1),
  Last: values => values.last(),
), columns: ()))
#display-table(data, grand-summary-rows(functions: (Kind: type, Read: array), format: value => [#value]))
#display-table(data, grand-summary-rows())
#display-table(data, grand-summary-rows(functions: (:)))

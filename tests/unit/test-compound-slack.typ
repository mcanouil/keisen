// A number narrower than its position down the column leaves slack at its
// end. The slack moves out of the value's box into the glue after it, so the
// glue sits right beside the digits. The slack is the width the trailing slots
// lose when shrunk to the row's own rendering, walking back from the end until
// the first slot the row fills.

#import "../../lib.typ": columns-combine, format-number, substitute-missing
#import "../../src/format/compound.typ": compound-slack
#import "../../src/parts/summaries.typ": summary-values
#import "../../src/render/layout.typ": column-cells, metrics
#import "../../src/spec.typ": build-spec

#let build(low, high, format: format-number(("low", "high"), decimals: 2), extra: ()) = build-spec(
  (low: low, high: high),
  (format, ..extra, columns-combine("interval", ("low", "high"), (low, high) => [#low, #high])),
  (:),
)

#let measured(spec, text-style: (part, row, name) => none) = {
  let cells = column-cells(spec).first()
  let metric = metrics(spec, (cells,), summary-values(spec), text-style: text-style).first()
  (cells: cells, metric: metric)
}

#let slack-of(column, row) = compound-slack(column.cells.at(row).pieces.at(0), column.metric.pieces.at(0))

// A bold row widens the fraction box; a regular row's shorter fraction leaves
// the difference as slack.
#context {
  let column = measured(
    build((0.25, 0.20), (0.5, 0.5)),
    text-style: (part, row, name) => if row == 0 { (weight: "bold") } else { none },
  )
  let slack = slack-of(column, 1).slack
  assert(slack > 0pt, message: "a regular row beside a bold one has slack")
  assert.eq(slack, measure(text(weight: "bold")[25]).width - measure[20].width)
}

// An integer among decimals has no separator and no fraction, so both widths
// are slack, and no gap opens before the glue.
#context {
  let column = measured(build((9.04, 11.2), (0.5, 0.5), format: format-number(("low", "high"), significant: 2)))
  let number = column.metric.pieces.at(0).number
  assert.eq(slack-of(column, 1).slack, number.fraction + number.separator)
}

// A value that is not a number keeps its box.
#context {
  let column = measured(build(
    (none, 0.2),
    (0.5, 0.5),
    extra: (substitute-missing("low", replacement: [n.e.]),),
  ))
  let result = slack-of(column, 0)
  assert.eq(result.slack, 0pt)
  assert.eq(result.number, column.metric.pieces.at(0).number)
}

// The run keeps its total width: the hugged slots and the slack add up to the
// position's width in every row.
#context {
  let column = measured(
    build((-0.61, 9.5, 11.2, 0.07), (0.5, 0.5, 0.5, 0.5), format: format-number(("low", "high"), significant: 2)),
    text-style: (part, row, name) => if row == 3 { (weight: "bold") } else { none },
  )
  let total = column.metric.pieces.at(0).number.values().sum()
  for row in range(column.cells.len()) {
    let result = slack-of(column, row)
    assert.eq(result.number.values().sum() + result.slack, total, message: "row " + str(row))
  }
}

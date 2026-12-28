// A bold row renders wider digits than the rows around it. The fraction and
// exponent boxes fit each text style, so a regular row shows no gap before its
// unit, and the width saved goes after the unit.

#import "../../lib.typ": aggregate-sum, format-percent, grand-summary-rows
#import "../../src/format/align.typ": align-slots, column-metrics, fitted, styled-metrics
#import "../../src/parts/summaries.typ": summary-values
#import "../../src/render/layout.typ": align-cell, column-cells, metrics, summarised
#import "../../src/spec.typ": build-spec

#let bold = (weight: "bold")

#let number(integer, fraction, exponent: none, suffix: [%]) = (
  kind: "number",
  sign: "",
  prefix: none,
  integer: integer,
  separator: if fraction == "" { "" } else { "." },
  fraction: fraction,
  exponent: exponent,
  suffix: suffix,
)

#let width(body, style: none) = measure(if style == none { body } else { text(..style, body) }).width
#let close(got, expected) = assert(
  calc.abs((got - expected).pt()) < 0.001,
  message: "got " + repr(got) + ", expected " + repr(expected),
)

// The widths of the five boxes a padded number is made of.
#let boxes(cell) = {
  let body = if cell.has("child") { cell.child } else { cell.body }
  body.children.filter(child => child.func() == box).map(child => child.width.length)
}

// Regular rows fit the widest regular fraction, a value with fewer decimals
// keeps its space, and every cell keeps the column's width.
#context {
  let column = (number("12", "25"), number("3", "5"), number("104", "75"))
  let styles = (none, none, bold)
  let metric = styled-metrics(column, styles)
  let rows = column.zip(styles).map(((value, style)) => boxes(align-slots(value, fitted(metric, style))))

  let regular = calc.max(width[25], width[5], width[75])
  close(rows.at(0).at(2), regular)
  close(rows.at(1).at(2), regular)
  close(rows.at(2).at(2), metric.fraction)
  assert(regular < metric.fraction)

  let total = column-metrics(column, styles: styles).values().sum()
  for row in rows {
    close(row.sum(), total)
    close(row.at(0), metric.integer)
    close(row.at(1), metric.separator)
  }
}

// The exponent box fits the style too.
#context {
  let column = (number("1", "25", exponent: [× 10], suffix: [ m]), number("4", "75", exponent: [× 10], suffix: [ m]))
  let metric = styled-metrics(column, (none, bold))
  close(boxes(align-slots(column.first(), fitted(metric, none))).at(3), width[× 10])
  assert(width[× 10] < metric.exponent)
}

// A bold row with fewer decimals than a regular one: its fit would be wider
// than the column, so it stops at the column's width.
#context {
  let column = (number("1", "2345"), number("3", "4"))
  let metric = styled-metrics(column, (none, bold))
  let row = boxes(align-slots(column.last(), fitted(metric, bold)))
  close(row.at(2), metric.fraction)
  close(row.sum(), column-metrics(column, styles: (none, bold)).values().sum())
}

// A smaller row's unit follows its own digits.
#context {
  let column = (number("1", "25"), number("4", "75"))
  let small = (size: 0.5em)
  let metric = styled-metrics(column, (none, small))
  close(boxes(align-slots(column.last(), fitted(metric, small))).at(2), calc.max(width([25], style: small), width([75], style: small)))
}

// A fill changes no width, so it starts no fit, and a column with one style
// renders as it does from the plain metrics.
#context {
  let column = (number("12", "25"), number("3", "5"))
  let metric = styled-metrics(column, (none, (fill: red)))
  assert.eq(metric.fits, ())
  assert.eq(align-slots(column.first(), fitted(metric, none)), align-slots(column.first(), column-metrics(column)))

  let mixed = styled-metrics(column + column, (none, (fill: red), bold, bold + (fill: blue)))
  assert.eq(mixed.fits.len(), 2)
  assert.eq(
    align-slots(column.first(), fitted(mixed, bold)),
    align-slots(column.first(), fitted(mixed, bold + (fill: blue))),
  )
}

// A value that is not a number stays as it is, and a column of them has no
// metrics.
#context {
  let metric = styled-metrics(([n.e.], number("3", "5")), (bold, none))
  assert.eq(align-slots([n.e.], fitted(metric, bold)), [n.e.])
  assert.eq(styled-metrics(([n.e.],), (bold,)), none)
}

// The renderer fits body cells and summary cells alike.
#context {
  let spec = build-spec(
    (x: (0.1225, 0.0350)),
    (format-percent("x", decimals: 2), grand-summary-rows(functions: ("Total": aggregate-sum))),
    (:),
  )
  let cells = column-cells(spec).first()
  let summaries = summary-values(spec)
  let total = summaries.grand.first()
  let metric = metrics(
    spec,
    (cells,),
    summaries,
    text-style: (part, row, name) => if part == "grand-summary" { bold } else { none },
  ).first()
  let body = boxes(align-cell(cells.first(), metric))
  let summary = boxes(summarised(spec, total, "x", metric, style: bold))
  close(body.at(2), calc.max(width[25], width[50], width[75]))
  assert(body.at(2) < summary.at(2))
  close(body.sum(), summary.sum())
}

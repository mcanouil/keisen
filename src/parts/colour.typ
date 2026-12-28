///! Data-driven colour across a column.

#import "../data.typ": column
#import "../format/apply.typ": matches-row
#import "../format/number.typ": to-decimal
#import "../utils/colour.typ": fraction-of, readable-on, resolve-colour, sample-palette
#import "../utils/errors.typ": check, column-name, fail

// `palette` is a positional argument for the same reason `columns` is on the
// format family: a positional parameter cannot carry a default.
// A colour may be written as a hex string, which reads better in a document
// than rgb() around every stop.

#let data-colour(
  palette,
  columns: auto,
  rows: auto,
  domain: auto,
  target: "fill",
  missing: none,
  reverse: false,
) = {
  let stops = if type(palette) == array { palette.map(stop => resolve-colour(stop, "data-colour", "palette")) } else {
    (resolve-colour(palette, "data-colour", "palette"),)
  }
  check(
    stops.len() > 0,
    "data-colour",
    "the palette is empty",
    hint: "Give at least one colour, or two for a gradient.",
  )
  (
  kind: "colour",
  palette: stops,
  columns: columns,
  rows: rows,
  domain: domain,
  target: target,
  missing: resolve-colour(missing, "data-colour", "missing"),
  reverse: reverse,
  )
}

// Where a value sits on the scale, or none for a value the scale cannot place.
// A number never goes through `to-decimal`: it refuses magnitudes past 28
// digits, such as a p-value of 1e-40. A string does, so it reads as a formatter
// reads it.
#let colour-number(value) = {
  if type(value) in (int, float, decimal) {
    // NaN is a gap, as `is-missing` says.
    let number = float(value)
    return if number.is-nan() { none } else { number }
  }
  if type(value) != str { return none }
  let number = to-decimal(value)
  if number == none { none } else { float(number) }
}

// The domain spans every matching row in the column, not each group separately:
// per-group scaling is one data-colour per group with a rows predicate, which
// keeps one rule rather than adding an option.
#let _domain(directive, rows, name) = {
  if directive.domain != auto { return directive.domain }
  let matched = rows.filter(row => matches-row(directive.rows, row))
  let numbers = column(matched, name).map(colour-number)
  // A span that ends at infinity places no value on the palette.
  let infinite = numbers.position(number => number in (float.inf, -float.inf))
  if infinite != none {
    fail(
      "data-colour",
      "column " + column-name(name) + " holds an infinite value in row " + str(matched.at(infinite)._index),
      hint: "Give a domain, such as domain: (0, 100), which clamps an infinite value.",
    )
  }
  let values = numbers.filter(number => number != none)
  if values.len() == 0 { return none }
  (calc.min(..values), calc.max(..values))
}

// Styles for one column, keyed by row position, so the caller merges them into
// the style index like any other source of cell styling.
#let colour-styles(directive, rows, name) = {
  // A column the scale can place nothing in has no domain, and every matching
  // row in it is a gap: `_domain` reads the same rows this loop does, so a
  // column with a domain of none holds no number for the loop to place. The
  // missing colour still applies, which is why there is no early return here.
  let domain = _domain(directive, rows, name)

  let styles = (:)
  for row in rows {
    if not matches-row(directive.rows, row) { continue }
    let value = row.at(name, default: none)
    let number = colour-number(value)
    if number == none {
      if directive.missing != none {
        styles.insert(
          str(row._index),
          if directive.target == "fill" {
            (fill: directive.missing, text: (fill: readable-on(directive.missing)))
          } else {
            (text: (fill: directive.missing))
          },
        )
      }
      continue
    }

    let fraction = fraction-of(number, domain.first(), domain.last())
    if directive.reverse { fraction = 1.0 - fraction }
    let colour = sample-palette(directive.palette, fraction)

    styles.insert(
      str(row._index),
      if directive.target == "fill" {
        // Text contrast is chosen rather than left to chance: a dark fill under
        // black text is unreadable, and nothing else would notice.
        (fill: colour, text: (fill: readable-on(colour)))
      } else {
        (text: (fill: colour))
      },
    )
  }
  styles
}

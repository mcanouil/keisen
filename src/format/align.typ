///! Decimal alignment of formatted values.
///!
///! A column of numbers reads as a column only when the separators line up.
///! The package measures the formatted fragments rather than the cells: `measure`
///! assumes infinite space and ignores the column tracks a table imposes
///! (typst/typst#3943), so a cell measurement would not be the width the cell
///! ends up with, while a run of digits is unbreakable and measures exactly.
///!
///! Each numeric cell becomes a right-aligned integer box, the separator, and a
///! left-aligned fraction box, every box being the column's widest, except that
///! the fraction and exponent boxes fit the cell's own text style. The sign and
///! a leading prefix sit in the integer box, against the digits: a slot of their
///! own would open a gap between `−` and `0.42` whenever a wider integer sits in
///! the same column.

// The part before the separator: sign, prefix and integer digits, as one run.
#let _leading(value) = (
  [#(value.sign)] + (if value.prefix == none { [] } else { value.prefix }) + [#(value.integer)]
)

// The widest rendering of each slot in a column, measured with the text
// settings in force where the table sits. `styles`, when given, holds one
// `text` argument dictionary or `none` per cell: a bold row renders its digits
// wider, and a box measured at regular weight would wrap them. `dress` is
// applied to every fragment before measuring, for a value a combine pattern
// wraps in an element of its own.
#let column-metrics(slots, styles: none, dress: body => body) = {
  let styles = if styles == none { (none,) * slots.len() } else { styles }
  let numbers = slots.zip(styles).filter(((value, style)) => (
    type(value) == dictionary and value.at("kind", default: none) == "number"
  ))
  if numbers.len() == 0 { return none }

  let widest(render) = {
    let widths = numbers.map(((value, style)) => {
      let body = dress(render(value))
      measure(if style == none { body } else { text(..style, body) }).width
    })
    if widths.len() == 0 { 0pt } else { calc.max(..widths) }
  }

  (
    integer: widest(_leading),
    separator: widest(value => [#(value.separator)]),
    fraction: widest(value => [#(value.fraction)]),
    exponent: widest(value => if value.exponent == none { [] } else { value.exponent }),
    trail: widest(value => if value.suffix == none { [] } else { value.suffix }),
  )
}

// The part of a cell's text style that can change a width. A fill never does,
// and `data-colour` sets one per cell, so it must not count as another style.
#let _width-style(style) = {
  if style == none { return none }
  let kept = style.pairs().filter(((name, _)) => name != "fill").to-dict()
  if kept.len() == 0 { none } else { kept }
}

// The column metrics, with the fraction and exponent widths each text style
// needs. A bold row widens those boxes for the whole column, and in a regular
// row the difference would show as a gap before the unit. `fits` holds one
// `(style, fraction, exponent)` per style. All the numbers of the column are
// measured in that style, so the units of its rows line up with each other. A
// fit never exceeds the column's width. A column with one style has no fits.
#let styled-metrics(slots, styles) = {
  let metrics = column-metrics(slots, styles: styles)
  if metrics == none { return none }
  let distinct = styles.map(_width-style).dedup()
  let fits = if distinct.len() < 2 { () } else {
    distinct.map(style => {
      let own = column-metrics(slots, styles: (style,) * slots.len())
      (
        style: style,
        fraction: calc.min(own.fraction, metrics.fraction),
        exponent: calc.min(own.exponent, metrics.exponent),
      )
    })
  }
  metrics + (fits: fits)
}

// One cell, padded to the column metrics. Anything that is not a formatted
// number is opaque: a substitution or a bespoke formatter follows the column
// alignment instead.
//
// `style` is the cell's `text` style, which selects its fit. The width a fit
// saves goes after the suffix, so every cell keeps the column's width.
#let align-slots(value, metrics, style: none) = {
  if metrics == none { return value }
  if type(value) != dictionary or value.at("kind", default: none) != "number" { return value }

  let exponent = if value.exponent == none { [] } else { value.exponent }
  let trail = if value.suffix == none { [] } else { value.suffix }

  let key = _width-style(style)
  let fit = metrics.at("fits", default: ()).find(fit => fit.style == key)
  if fit == none { fit = metrics }
  let saved = (metrics.fraction - fit.fraction) + (metrics.exponent - fit.exponent)

  // The slots are absolute, not direction-relative, and the run is pinned to
  // ltr: a number reads left to right in every script, including the
  // right-to-left ones. Without the pin, right-to-left text lays these boxes
  // out in reverse and 1256.750 renders as 750.256 1.
  //
  // Written as a sequence rather than a `+` chain: a leading `+` on a new line
  // parses as a unary operator on content.
  text(dir: ltr, {
    box(width: metrics.integer, align(right, _leading(value)))
    box(width: metrics.separator, align(center, [#(value.separator)]))
    box(width: fit.fraction, align(left, [#(value.fraction)]))
    box(width: fit.exponent, align(left, exponent))
    box(width: metrics.trail + saved, align(left, trail))
  })
}

#import "../../lib.typ": *
#import "../../src/format/align.typ": column-metrics
#import "../../src/format/apply.typ": apply-formats

#let slots(directive, value) = apply-formats(((amount: value, _index: 0),), (directive,), "amount").first()
#let read(directive, value) = {
  let found = slots(directive, value)
  (found.sign + found.integer + found.separator + found.fraction, found.exponent, found.suffix)
}

#let compact = format-number("amount", compact: true)
#assert.eq(read(compact, 1234567), ("1.2", [M], none))
#assert.eq(read(compact, 2500), ("2.5", [K], none))
#assert.eq(read(compact, 2000), ("2.0", [K], none))
#assert.eq(read(compact, 12), ("12", none, none))
#assert.eq(read(compact, 0), ("0", none, none))
#assert.eq(read(compact, 1.04), ("1.0", none, none))
#assert.eq(read(compact, 0.5), ("0.5", none, none))
#assert.eq(read(compact, -2500), ("\u{2212}2.5", [K], none))
#assert.eq(read(compact, "2500000000"), ("2.5", [B], none))
#assert.eq(read(compact, 3200000000000), ("3.2", [T], none))

// Rounding that reaches a thousand moves to the next unit.
#assert.eq(read(compact, 999.96), ("1.0", [K], none))
#assert.eq(read(compact, 999950), ("1.0", [M], none))
#assert.eq(read(compact, -999950), ("\u{2212}1.0", [M], none))

// Past the last unit the number grows.
#assert.eq(slots(compact, 4.56e16).integer, "45" + sym.space.thin + "600")

// Any group separator works, and a value that rounds to a thousand still moves up.
#for (separator, large) in (([,], [45] + [,] + [600]), (none, "45600"), (sym.comma, "45" + sym.comma + "600")) {
  let separated = format-number("amount", compact: true, group-separator: separator)
  assert.eq(slots(separated, 4.56e16).integer, large)
  assert.eq(read(separated, 999950), ("1.0", [M], none))
}

// `scale` applies once, before the unit.
#assert.eq(read(format-number("amount", compact: true, scale: 1000), 2.5), ("2.5", [K], none))

// A written count is kept, unit or not.
#assert.eq(read(format-number("amount", compact: true, decimals: 2), 12), ("12.00", none, none))
#assert.eq(read(format-number("amount", compact: true, decimals: 0), 1499), ("1", [K], none))
#assert.eq(read(format-number("amount", compact: true, significant: 3), 1234567), ("1.23", [M], none))

// A count that a currency or a percentage brings is kept too.
#assert.eq(read(format-currency("amount", compact: true, position: end), 12), ("12.00", none, sym.space.nobreak + [€]))
#assert.eq(read(format-currency("amount", compact: true, position: end), 1234567), ("1.23", [M], sym.space.nobreak + [€]))
#assert.eq(read(format-percent("amount", compact: true), 25), ("2.5", [K], sym.space.nobreak + [%]))

// A formatter that shows no decimals still says what a unit rounds away.
#assert.eq(read(format-integer("amount", compact: true), 1499), ("1.5", [K], none))
#assert.eq(read(format-integer("amount", compact: true), 12), ("12", none, none))
#assert.eq(read(format-currency("amount", currency: "JPY", compact: true), 1500000), ("1.5", [M], none))
#assert.eq(read(format-currency("amount", currency: "JPY", compact: true), 12), ("12", none, none))
#assert.eq(read(format-currency("amount", currency: "JPY", compact: true, decimals: 0), 1500000), ("2", [M], none))

// The unit comes before the suffix.
#assert.eq(read(format-number("amount", compact: true, suffix: [~kg]), 2500), ("2.5", [K], [~kg]))

// A closing parenthesis follows the number, or the symbol after it.
#let accounting = format-number("amount", compact: true, negative: "parentheses")
#assert.eq(read(accounting, -2500), ("(2.5", [K] + [)], none))
#assert.eq(read(accounting, -12), ("(12", [)], none))
#assert.eq(
  read(format-currency("amount", compact: true, position: end, negative: "parentheses"), -2500),
  ("(2.50", [K], sym.space.nobreak + [€] + [)]),
)

// Without `compact`, nothing changes.
#assert.eq(read(format-number("amount"), 1234), ("1" + sym.space.thin + "234.00", none, none))

// An infinity is written as the caller says, with no unit.
#assert.eq(slots(format-number("amount", compact: true, infinity: [inf]), float.inf), [inf])

// The unit has a box of its own, so the symbol after it stays in line.
#context {
  let euros = format-currency("amount", compact: true, position: end)
  let column = (12, 1500).map(value => slots(euros, value))
  let metrics = column-metrics(column)
  assert.eq(metrics.exponent, measure([K]).width)
  assert.eq(metrics.trail, measure(sym.space.nobreak + [€]).width)
}

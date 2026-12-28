#import "../../lib.typ": *
#import "../../src/format/apply.typ": apply-formats

#let slots(directive, value) = apply-formats(((amount: value, _index: 0),), (directive,), "amount").first()
#let accounting = format-number("amount", negative: "parentheses")

// The parentheses take the sign slot and end the suffix slot.
#let negative = slots(accounting, -1500.25)
#assert.eq((negative.sign, negative.suffix), ("(", [)]))

#let positive = slots(accounting, 329)
#assert.eq((positive.sign, positive.suffix), ("", none))

// A value rounded to zero has no sign, so it has no parentheses either.
#assert.eq(slots(accounting, -0.001).sign, "")
#assert.eq(slots(format-number("amount", negative: "parentheses", negative-zero: true), -0.001).sign, "(")

// The rest of the number family forwards the option.
#assert.eq(slots(format-integer("amount", negative: "parentheses"), -4).sign, "(")
#assert.eq(slots(format-percent("amount", negative: "parentheses"), -0.15).suffix, sym.space.nobreak + [%] + [)])
#assert.eq(slots(format-currency("amount", negative: "parentheses"), -4).prefix, [€])
#assert.eq(
  slots(format-currency("amount", negative: "parentheses", position: end), -4).suffix,
  sym.space.nobreak + [€] + [)],
)

// A negative infinity written through `infinity:` takes parentheses too.
#assert.eq(slots(format-number("amount", negative: "parentheses", infinity: [n/a]), -float.inf), [(] + [n/a] + [)])
#assert.eq(slots(format-number("amount", negative: "parentheses", infinity: [n/a]), float.inf), [n/a])

// The default stays the minus sign.
#assert.eq(slots(format-number("amount"), -4).sign, "\u{2212}")
#assert.eq(slots(format-number("amount", negative: "minus"), -4).sign, "\u{2212}")

// A numeric string reads as the float of the same value in every reader, and a
// string that is not a number reads as none in all of them.

#import "../../lib.typ": (
  aggregate-max, aggregate-mean, aggregate-sum, columns-align, format-bytes, format-currency, format-integer, format-number,
  format-percent, format-scientific,
)
#import "../../src/format/apply.typ": apply-formats
#import "../../src/format/nanoplot.typ": series-of
#import "../../src/format/number.typ": plain-digits, reading-of, to-decimal
#import "../../src/format/scientific.typ": _digits
#import "../../src/render/layout.typ": column-alignments, infer-alignment
#import "../../src/spec.typ": build-spec

#let slots(directive, value) = apply-formats(((amount: value, _index: 0),), (directive,), "amount").first()
#let formatters = (
  format-number,
  format-integer,
  format-percent,
  format-currency,
  format-bytes,
  format-scientific,
)

// --- exponent strings a decimal holds ---

#for (written, number) in (
  ("1e-05", 1e-5),
  ("1E5", 1e5),
  ("1e+05", 1e5),
  ("-1.5e3", -1.5e3),
  ("+2.5E-3", 2.5e-3),
  ("0012.50e1", 125.0),
  ("0e400", 0.0),
  ("1.00000000000000000000000000000e-5", 1e-5),
) {
  assert.eq(to-decimal(written), to-decimal(number), message: written)
  assert.eq(reading-of(written), number, message: written)
  for aggregate in (aggregate-sum, aggregate-max, aggregate-mean) {
    assert.eq(aggregate((written, "7")), aggregate((number, 7)), message: written)
  }
  for formatter in formatters {
    assert.eq(slots(formatter("amount"), written), slots(formatter("amount"), number), message: written)
  }
}

#assert.eq(aggregate-sum(("100", "1e+05", "200")), decimal("100300"))

// --- exponent strings past what a decimal holds, as the float reads ---

#for (written, number) in (("1e-40", 1e-40), ("-2.5e40", -2.5e40), ("2.5e-310", 2.5e-310), ("1.7e308", 1.7e308)) {
  assert.eq(to-decimal(written), none, message: written)
  assert.eq(to-decimal(number), none, message: written)
  assert.eq(reading-of(written), number, message: written)
  assert.eq(
    slots(format-scientific("amount"), written),
    slots(format-scientific("amount"), number),
    message: written,
  )
}

// --- strings that are not numbers ---

#for written in (
  "1e400", "-1e400", "1e-400", "1e99999999999999999999", "1e-99999999999999999999",
  ".5", "5.", " 12 ", "1,234", "0x1F", "inf", "NaN", "", "e5", "1e", "1e+", "1e5.5", "1 e5", "--1", "١٢",
) {
  assert.eq(plain-digits(written), none, message: written)
  assert.eq(to-decimal(written), none, message: written)
  assert.eq(_digits(written), none, message: written)
  assert.eq(reading-of(written), none, message: written)
  assert.eq(aggregate-sum((written, "7")), decimal(7), message: written)
  assert.eq(aggregate-max((written, "7")), decimal(7), message: written)
  assert.eq(aggregate-mean((written, "7")), 7.0, message: written)
}

// --- a string without an exponent keeps the digits it was written with ---

#assert.eq(plain-digits("00123.50"), "00123.50")
#assert.eq(str(to-decimal("1.50")), "1.50")
// An identifier of more than 28 digits is not a reading.
#assert.eq(reading-of("9" * 28), float("9" * 28))
#assert.eq(reading-of("9" * 29), none)

// --- a column aligns to the end when every value that is present is a number ---

#let edge(..values) = infer-alignment(values.pos().map(value => (id: value)), "id")

#for values in (
  ("1.5", "2"),
  ("1.5", 2, decimal("3")),
  ("1.5", "", none, float.nan, "  "),
  ("00123", "007"),
  ("2024", "75001"),
  ("+33612345678",),
  ("1.0", "-5"),
  ("0.04", "1e-05", "1e-40"),
  // A code that has the form of a number reads as one.
  ("1e5", "2e7"),
  ("9" * 28,),
) {
  assert.eq(edge(..values), end, message: repr(values))
}

#for values in (
  (),
  ("",),
  (none, "", float.nan),
  ("1.5", "n/a"),
  (1.5, "n/a"),
  ("12 345",),
  ("1,234",),
  (" 7",),
  (".5",),
  ("5.",),
  ("2026-01-02",),
  ("1e400",),
  // One identifier of more than 28 digits moves its column to the start.
  ("123", "9" * 29),
  (true,),
) {
  assert.eq(edge(..values), start, message: repr(values))
}

#let alignments(..directives) = column-alignments(build-spec(
  (id: ("007", "012"), amount: ("1.5", "20")),
  directives.pos(),
  (:),
))
#assert.eq(alignments(), (end, end))
#assert.eq(alignments(format-number("amount")), (end, end))
#assert.eq(alignments(columns-align(start, columns: "id")), (start, end))

// --- a series reads its strings, and keeps the place of the others ---

#assert.eq(series-of(("1", 2, "n/a", "1e-05", "")), (1.0, 2.0, none, 1e-5, none))

// Values that decimal cannot represent are rejected before they reach it,
// because Typst has no try and a decimal overflow raises a raw error.

#import "../../src/data.typ": normalise
#import "../../src/format/apply.typ": apply-formats
#import "../../src/format/number.typ": format-number, format-value, group-digits, round-decimal, to-decimal

// The largest decimal, written here rather than imported: the module holds the
// same constant, and a test that read it would agree with the module about a
// value both of them could have wrong.
#let largest = decimal("79228162514264337593543950335")

// --- magnitude, both ends ---

// Too large to construct.
#assert.eq(to-decimal(1e30), none)
#assert.eq(to-decimal(-1e30), none)

// Too small to construct: the shortest round-trip string carries more
// fractional digits than a decimal holds. A p-value column reaches this.
#assert.eq(to-decimal(1.23e-30), none)
#assert.eq(to-decimal(5e-324), none)

// Zero is representable, and so is anything inside the range.
#assert.eq(to-decimal(0.0), decimal("0"))
#assert.eq(to-decimal(1e-20), decimal("0.00000000000000000001"))
#assert.eq(to-decimal(1e20), decimal("100000000000000000000"))

// --- strings are checked for magnitude as well as shape ---

#assert.eq(to-decimal("123456789012345678901234567890123456789"), none)
#assert.eq(to-decimal("0." + "0" * 40 + "1"), none)
#assert.eq(to-decimal("123456789.5"), decimal("123456789.5"))

// --- grouping sizes that would not terminate ---

// A size of zero reads as "no grouping" rather than looping forever.
#assert.eq(group-digits("1234567", 0, " "), "1234567")
#assert.eq(group-digits("1234567", -1, " "), "1234567")

// --- half-even beyond the integer range ---

// The tie test used to go through calc.trunc, which is an int, so a shifted
// value beyond the integer range took plain rounding and answered half-up. Both
// halves of the test are read in decimal now, so the size of the value says
// nothing about which answer it gets.
#assert.eq(
  round-decimal(decimal("12345678901234567890.5"), 0, "half-even"),
  decimal("12345678901234567890"),
)
#assert.eq(
  round-decimal(decimal("12345678901234567891.5"), 0, "half-even"),
  decimal("12345678901234567892"),
)
#assert.eq(
  round-decimal(decimal("-12345678901234567890.5"), 0, "half-even"),
  decimal("-12345678901234567890"),
)

// The reproduction the defect was filed with: the shift lands one unit past the
// largest integer, which is where the int test gave up.
#assert.eq(
  round-decimal(decimal("922337203685477580.85"), 1, "half-even"),
  decimal("922337203685477580.8"),
)
#assert.eq(round-decimal(decimal("2.5"), 0, "half-even"), decimal("2"))

// --- half-even beyond the shift a decimal can hold ---

// The shift is what overflows, and the room for it falls as the place rises. A
// value with no room has no fractional digit left at that place, so it cannot
// sit on a tie and plain rounding is exact for it. The value itself is what is
// pinned: the fallback is the half-up branch, so comparing the two modes could
// only ever catch a raise, never a wrong answer.
#assert.eq(round-decimal(decimal("12345"), 28, "half-even"), decimal("12345"))

// The negative side takes the same branch, and the tie test behind it has a
// mirror of its own.
#assert.eq(round-decimal(decimal("-12345"), 28, "half-even"), decimal("-12345"))

// The boundary itself, at every place the contract allows, and at the full
// precision the type carries. A whole number either side of it is too coarse:
// at 22 places the boundary is 7922816.2514264337593543950335, so the window
// between it and 7922817 goes unread, and the first value that overflows lives
// in that window.
//
// The threshold is a quotient, so it is exact only while dividing by a power of
// ten moves the point rather than dropping a digit. Rounded up, it would let
// the first overflowing value through, which is what the first assertion holds.
// A value above it must reach the fallback and stay there.
//
// Dividing by a power of ten moves the scale and leaves the mantissa alone, so
// the boundary carries the largest mantissa the type has at every place here.
// Adding to it therefore rescales rather than stepping by one unit of the last
// place, and lands somewhere above the boundary instead. That is all the case
// needs, since no decimal is representable in between, and the assertion below
// says so rather than leaving it to be assumed.
#for digits in range(1, 29) {
  let scale = calc.pow(decimal(10), digits)
  let boundary = largest / scale
  // Read as digits rather than by shifting back, which would raise at the
  // multiplication in the one case this exists to catch and report nothing.
  assert.eq(
    str(boundary).replace(".", "").len(),
    str(largest).len(),
    message: "the threshold dropped a digit at " + str(digits) + " places",
  )
  assert.eq(round-decimal(boundary, digits, "half-even"), boundary)

  let above = boundary + decimal(1) / scale
  assert(above > boundary, message: "the step did not clear the boundary at " + str(digits))
  // The rescale leaves fewer places than were asked for, so the fallback owes
  // the value back unchanged. Pinned as a value rather than against half-up,
  // which is the branch the fallback runs.
  assert.eq(round-decimal(above, digits, "half-even"), above)

  // A bound that is too strict answers half-up where a tie sits, and only the
  // shift can find a tie. This one sits one place past what was asked for and
  // far below the boundary, so it must take the shift at every place.
  //
  // A decimal holds 28 places, so a tie one place past 28 is not representable
  // and the last iteration has none to offer. The boundary above is swept there
  // all the same, since that is where the guard fires.
  if digits < 28 {
    let tie = decimal("2.5") / scale
    assert.eq(round-decimal(tie, digits, "half-even"), decimal(2) / scale)
    assert.eq(round-decimal(tie, digits, "half-up"), decimal(3) / scale)
  }
}

// --- half-even below the point, where the shift divides ---

// The negative side of the contract: a place below zero divides first and
// multiplies back at the end, and the tie test has a mirror of its own.
#assert.eq(round-decimal(decimal("150"), -2, "half-even"), decimal("200"))
#assert.eq(round-decimal(decimal("250"), -2, "half-even"), decimal("200"))
#assert.eq(round-decimal(decimal("-150"), -2, "half-even"), decimal("-200"))
#assert.eq(round-decimal(decimal("-250"), -2, "half-even"), decimal("-200"))

// A tie at a place the shift still reaches is unaffected.
#assert.eq(round-decimal(decimal("0.5"), 0, "half-even"), decimal("0"))
#assert.eq(round-decimal(decimal("1.5"), 0, "half-even"), decimal("2"))

// --- the range of the answer, at every place above the point ---

// A place above the point asks for a multiple of ten, and the largest one a
// decimal holds is smaller than the largest decimal. Both modes measure the
// answer before taking it, and the two expect-fail fixtures hold the refusal at
// the far end. What is swept here is the passing side, which a bound that was
// too strict would take away: the largest multiple at each place must come back
// unchanged, since a multiple of the scale is already rounded to it.
//
// The multiple is built from the digits of `largest` rather than by dividing,
// which would need a whole number to truncate and put the 64-bit range back in.
#for place in range(1, 29) {
  let digits = str(largest)
  let top = decimal(digits.slice(0, digits.len() - place) + "0" * place)
  assert(top <= largest, message: "the multiple ran past the largest decimal at " + str(place))
  assert.eq(round-decimal(top, -place, "half-up"), top)
  assert.eq(round-decimal(top, -place, "half-even"), top)
}

// --- a quotient that cannot be held exactly ---

// The answer counted in units of the scale needs more than the 28 fractional
// digits a decimal holds at a far place, so dividing by the scale rounds, and a
// value just above a tie reads as one. Typst's own rounding reads it that way.
// The place is read from the digits instead, so neither mode divides.
#let past-a-tie = decimal("5000000000000000000000000000.5")
#assert.eq(past-a-tie / calc.pow(decimal(10), 28), decimal("0.5"))
#let far = decimal("10000000000000000000000000000")
#let below-a-tie = decimal("4999999999999999999999999999.5")
#for mode in ("half-even", "half-up") {
  assert.eq(round-decimal(past-a-tie, -28, mode), far)
  assert.eq(round-decimal(-past-a-tie, -28, mode), -far)
  assert.eq(round-decimal(below-a-tie, -28, mode), decimal("0"))
  assert.eq(round-decimal(-below-a-tie, -28, mode), decimal("0"))
}

// A tie at the far place itself still parts the two modes.
#let on-a-tie = decimal("5000000000000000000000000000")
#assert.eq(round-decimal(on-a-tie, -28, "half-even"), decimal("0"))
#assert.eq(round-decimal(on-a-tie, -28, "half-up"), far)
#assert.eq(round-decimal(-on-a-tie, -28, "half-even"), decimal("0"))
#assert.eq(round-decimal(-on-a-tie, -28, "half-up"), -far)

// An odd count on a tie rounds away to the even one in half-even.
#assert.eq(round-decimal(decimal("15000000000000000000000000000"), -28, "half-even"), decimal("20000000000000000000000000000"))

// --- the directive, which is the path a caller takes ---

// The reproduction the defect was filed with went through the formatter, and
// the rounding mode reaches it from the directive. Driven from there, as
// tests/unit/test-theme-rounding.typ drives it, so a change that stopped
// forwarding the mode is caught here rather than at the helper alone.
#let rows = normalise((value: (12345,)))
#let formatted(rounding) = apply-formats(
  rows,
  (format-number("value", decimals: 28, rounding: rounding),),
  "value",
  options: (:),
).first()

#assert.eq(formatted("half-even"), formatted("half-up"))

// The slots themselves, so a change that makes both modes agree on the wrong
// answer is caught as well. The separator is the theme default, a thin space.
#assert.eq(formatted("half-even").integer, "12" + sym.space.thin + "345")
#assert.eq(formatted("half-even").fraction, "0" * 28)

#let scaled = (
  decimals: 0,
  significant: none,
  grouping: none,
  group-separator: "",
  decimal-separator: ".",
  sign: false,
  rounding: "half-up",
  negative-zero: false,
  negative: "minus",
)

// --- a product inside the range of a decimal is formatted ---

#assert.eq(
  format-value(decimal("39614081257132168796771975167"), (..scaled, scale: 2)).integer,
  "79228162514264337593543950334",
)
#assert.eq(format-value(2, (..scaled, scale: "100")).integer, "200")
#assert.eq(format-value(largest, (..scaled, scale: decimal("-1"))).sign, "\u{2212}")

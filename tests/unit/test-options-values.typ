// The options that keisen reads are checked, and the check lets through every
// value the reference gives. The refusals are in tests/expect-fail/, since a
// unit test cannot catch a panic.

#import "../../src/theme/options.typ": table-options

#for marks in ("numbers", "letters", "symbols") {
  assert.eq(table-options(footnote-marks: marks).options.footnote-marks, marks)
}
#for mode in ("half-up", "half-even") {
  assert.eq(table-options(number-rounding: mode).options.number-rounding, mode)
}
#for separator in (",", sym.space.nobreak, [,]) {
  assert.eq(table-options(number-group-separator: separator).options.number-group-separator, separator)
  assert.eq(table-options(number-decimal-separator: separator).options.number-decimal-separator, separator)
}
#for switch in (true, false) {
  let options = table-options(
    breakable: switch,
    infer-alignment: switch,
    decimal-align: switch,
    row-striping: switch,
    row-group-repeat: switch,
  ).options
  assert.eq(options.values(), (switch,) * 5)
}

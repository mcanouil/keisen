// Error message grammar: <scope>: <problem>; got <repr(value)>. <hint>

#import "../../src/utils/errors.typ": message

#assert.eq(message("data", "row 0 is not a dictionary"), "data: row 0 is not a dictionary")

#assert.eq(
  message("data", "column mass has 2 values, expected 3", value: 2, hint: "Columns must be equal length."),
  "data: column mass has 2 values, expected 3; got 2. Columns must be equal length.",
)

#assert.eq(
  message("columns-label", "unknown column", value: "masses"),
  "columns-label: unknown column; got \"masses\"",
)

#assert.eq(
  message("display-table", "data is empty", hint: "Pass at least one row."),
  "display-table: data is empty. Pass at least one row.",
)

#assert.eq(
  message("format-number", "scale must be a number", value: auto),
  "format-number: scale must be a number; got auto",
)

// A value of a listed type passes, and so do `none` and `auto` where they are
// listed. A type is not a value of itself.
#import "../../src/utils/errors.typ": check-content, check-type

#for (value, types) in (
  (1, int),
  (1, (int, float)),
  (none, (int, none)),
  (auto, (int, auto)),
  (int, type),
) { assert.eq(check-type("scope", "name", value, types, "a value"), none) }

#for value in ([a], "a", sym.dagger, 1, 1.5, decimal("1.5"), none) {
  assert.eq(check-content("scope", "name", value), none)
}
#assert.eq(check-content("scope", "name", auto, allow-auto: true), none)

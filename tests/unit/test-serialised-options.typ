// JSON cannot write an alignment, so an alignment option arrives as a name, as
// the alignment of a column does. Before, the string reached the renderer and
// failed there with a Typst type error.

#import "../../lib.typ" as keisen
#import "../../src/theme/options.typ": DEFAULTS

#let resolved(options) = keisen._resolve-serialised(
  (kind: "display-table", data: (a: (1,)), options: options),
  (data, directives, theme) => theme,
)

#assert.eq(resolved(("header-align": "end")).header-align, end)
#assert.eq(resolved(("footer-align": "center")).footer-align, center)
#assert.eq(resolved(("column-labels-align": "left")).column-labels-align, left)
#assert.eq(resolved(("cell-vertical-align": "horizon")).cell-vertical-align, horizon)

// `auto` is the default of two of them, and JSON writes it as a name too.
#assert.eq(resolved(("column-labels-align": "auto")).column-labels-align, auto)
#assert.eq(resolved(("cell-vertical-align": "auto")).cell-vertical-align, auto)

// A value that is already a Typst value passes through, and so does an option
// that takes no alignment.
#assert.eq(resolved(("header-align": end)).header-align, end)
#assert.eq(resolved(("footnote-marks": "letters")).footnote-marks, "letters")

// Every option named for an alignment is decoded, so a new one cannot be missed.
// `decimal-align` is a switch and takes no alignment.
#import "../../src/spec/serialised.typ": OPTION-ALIGNMENTS
#assert.eq(
  OPTION-ALIGNMENTS.keys().sorted(),
  DEFAULTS.keys().filter(name => name.ends-with("-align") and name != "decimal-align").sorted(),
)

// The table renders, which is where the string used to fail.
#keisen.display-table(spec: (
  kind: "display-table",
  data: ((units: 1),),
  header: (title: "Sales"),
  source-notes: ("Note.",),
  options: (
    "header-align": "end",
    "column-labels-align": "center",
    "cell-vertical-align": "horizon",
    "footer-align": "end",
  ),
))

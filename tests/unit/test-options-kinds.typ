// Every option has one kind, so none is left unchecked, and the defaults and
// the presets pass their own check. The refusals are in tests/expect-fail/.

#import "../../src/theme/options.typ": (
  _CHOICES, _KINDS, _SEPARATORS, _SWITCHES, DEFAULTS, table-options, validate-options,
)
#import "../../src/theme/presets.typ": theme-booktabs, theme-compact, theme-default, theme-minimal
#import "../../lib.typ": aggregate-sum, display-table, grand-summary-rows, summary-rows, table-footnote, table-header
#import "../../lib.typ": cells-title, table-source-note, table-spanner, table-stub

#let kinds = _SWITCHES + _CHOICES.keys() + _SEPARATORS + _KINDS.map(kind => kind.names).flatten()
#for name in DEFAULTS.keys() {
  assert.eq(kinds.filter(other => other == name).len(), 1, message: name)
}
#assert.eq(kinds.len(), DEFAULTS.len())

#for options in (DEFAULTS, theme-default(), theme-booktabs(), theme-compact(), theme-minimal()) {
  assert.eq(validate-options(options, "test"), options)
}

// Every type that Typst takes where the option is used stays accepted.
#for (name, values) in (
  "header-title-size": (2pt, 1.1em),
  "summary-weight": ("bold", 700),
  "row-striping-fill": (none, auto, red, gradient.linear(red, blue), tiling(size: (2pt, 2pt))[.]),
  "row-border": (none, 1pt, red, gradient.linear(red, blue), stroke(red), (paint: red)),
  "header-align": (auto, end, horizon, center + horizon),
  "column-labels-align": (auto, end, horizon),
  "cell-vertical-align": (auto, top, horizon, bottom),
  "table-font": (none, "Libertinus Serif", ("Libertinus Serif",), (name: "Libertinus Serif", covers: "latin-in-cjk")),
  "table-font-size": (none, 9pt),
  "table-width": (auto, 12cm, 50%, 50% + 1pt),
  "cell-inset": (0.5em, 10%, 2% + 1pt, (x: 1pt), (1pt, 2pt), (x, y) => 1pt),
  "stub-indent-step": (1em, 5%, 5% + 1pt, 1fr),
) {
  for value in values {
    assert.eq(repr(table-options(..((name): value)).options.at(name)), repr(value))
  }
}

// A theme and a serialised spec with valid values compile with every part.
#let parts = (
  table-header(title: "Title", subtitle: "Subtitle"),
  table-stub(rowname: "name", group: "group"),
  table-spanner("Spanner", ("units",)),
  summary-rows(functions: (Subtotal: aggregate-sum), columns: ("units",)),
  grand-summary-rows(functions: (Total: aggregate-sum), columns: ("units",)),
  table-source-note("Source."),
  table-footnote("Note.", locations: cells-title()),
)
#let data = (group: ("a", "a"), name: ("x", "y"), units: (1, 2))
#display-table(data, ..parts, theme: theme-booktabs() + (
  "row-striping": true,
  "cell-vertical-align": horizon,
  "header-align": center,
  "table-width": 80%,
  "table-font-size": 9pt,
  "header-title-weight": 700,
  "row-group-fill": luma(230),
))
#display-table(spec: (
  kind: "display-table",
  data: data,
  options: (
    "header-align": "center",
    "cell-vertical-align": "horizon",
    "column-labels-align": "auto",
    "summary-weight": 700,
    "table-font": ("Libertinus Serif",),
  ),
))

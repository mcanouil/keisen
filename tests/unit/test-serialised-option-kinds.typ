// JSON has no length, no colour and no stroke, so a serialised option of one of
// these kinds arrives as a string. It is read into the value that
// `table-options` takes, and then checked as that value is.

#import "../../lib.typ" as keisen
#import "../../src/theme/options.typ": DEFAULTS, option-kind

#let resolved(options, theme: (:)) = keisen._resolve-serialised(
  (kind: "display-table", data: (a: (1,)), options: options),
  (data, directives, theme) => theme,
  theme: theme,
)
#let read(name, value) = resolved(((name): value)).at(name)

#let names(kind) = DEFAULTS.keys().filter(name => {
  let found = option-kind(name)
  found != none and found.at("kind", default: none) == kind
})

// Every option of a kind reads the same forms, so each is tried by name.
#for name in names("size") {
  for (written, value) in (("9pt", 9pt), ("0.9em", 0.9em), ("3mm", 3mm), ("1cm", 1cm), ("0.1in", 0.1in)) {
    assert.eq(read(name, written), value, message: name)
  }
}
#for name in names("fill") {
  assert.eq(read(name, "#08519c"), rgb("#08519c"), message: name)
}
#for name in names("border") {
  assert.eq(read(name, "#ff0000"), rgb("#ff0000"), message: name)
  assert.eq(read(name, "1pt"), 1pt, message: name)
  assert.eq(
    read(name, (paint: "#ff0000", thickness: "1pt", dash: "dashed")),
    (paint: rgb("#ff0000"), thickness: 1pt, dash: "dashed"),
    message: name,
  )
}
#assert.eq(read("row-border", (dash: ("4pt", "2pt"))), (dash: (4pt, 2pt)))
#for (written, value) in (("12cm", 12cm), ("100%", 100%), ("auto", auto)) {
  assert.eq(read("table-width", written), value)
}
#for (written, value) in (("1em", 1em), ("5%", 5%), ("1fr", 1fr)) {
  assert.eq(read("stub-indent-step", written), value)
}
#assert.eq(read("cell-inset", "4pt"), 4pt)
#assert.eq(read("cell-inset", (x: "4pt", y: "0.2em", left: none)), (x: 4pt, y: 0.2em))

// An option whose default is a length, a colour or no rule cannot be written in
// JSON as it stands, so each one has a kind that is read here. The names come
// from the defaults, so a new option without a kind is found.
#for (name, default) in DEFAULTS {
  let kind = option-kind(name)
  if type(default) in (length, color) or name.contains("border") or name.ends-with("-width") {
    assert(kind != none and "kind" in kind, message: name)
  }
}

// `null` stays where it says something: no rule, no fill, no separator, and the
// font and the size of the surrounding text.
#let nullable = (
  names("border")
    + names("fill")
    + ("table-font", "table-font-size", "number-group-separator")
)
#let theme = DEFAULTS.pairs().map(((name, value)) => (name, "theme")).to-dict()
#for name in DEFAULTS.keys() {
  assert.eq(
    resolved(((name): none), theme: theme).at(name),
    if name in nullable { none } else { "theme" },
    message: name,
  )
}

// A value that is already a Typst value passes through.
#for (name, value) in (
  "table-width": 80% + 1cm,
  "cell-inset": (x: 4pt),
  "row-striping-fill": luma(245),
  "row-border": 1pt + red,
  "stub-weight": 700,
  "table-font": "Libertinus Serif",
) {
  assert.eq(read(name, value), value, message: name)
}

// So does one inset per column, which only a specification written in Typst can
// hold.
#assert.eq(read("cell-inset", (4pt, (x: 2pt))), (4pt, (x: 2pt)))

// The options reach the table.
#let theme-of(options) = keisen._resolve-serialised(
  (kind: "display-table", data: (a: (1,)), options: options),
  keisen._build-spec,
).options
#assert.eq(theme-of(("cell-inset": "4pt", "table-border-top": none)), ("cell-inset": 4pt, "table-border-top": none))

#set page(width: auto, height: auto, margin: 0cm)
#let data = (name: ("Bolt", "Nut"), depth: (0, 1), units: (1, 2))
#context assert.eq(
  measure(keisen.display-table(spec: (
    kind: "display-table",
    data: data,
    header: (title: "Sales"),
    stub: (rowname: "name", indent: "depth"),
    options: (
      "table-font-size": "9pt",
      "table-width": "12cm",
      "header-title-size": "2em",
      "cell-inset": (x: "4pt", y: "8pt"),
      "stub-indent-step": "2em",
      "row-striping": true,
      "row-striping-fill": "#eeeeee",
      "row-border": (paint: "#08519c", thickness: "2pt"),
    ),
  ))),
  measure(keisen.display-table(
    data,
    keisen.table-header(title: [Sales]),
    keisen.table-stub(rowname: "name", indent: "depth"),
    keisen.table-options(
      table-font-size: 9pt,
      table-width: 12cm,
      header-title-size: 2em,
      cell-inset: (x: 4pt, y: 8pt),
      stub-indent-step: 2em,
      row-striping: true,
      row-striping-fill: rgb("#eeeeee"),
      row-border: 2pt + rgb("#08519c"),
    ),
  )),
)

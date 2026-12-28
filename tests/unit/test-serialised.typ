// A specification that survives JSON: formatters and aggregations named rather
// than passed, and predicates written as comparisons rather than closures.

#import "../../lib.typ": display-table
#import "../../src/format/apply.typ": formatter-for
#import "../../src/spec.typ": build-spec
#import "../../src/render/layout.typ": column-cells, slots-to-content
#import "../../src/parts/substitutions.typ": substitute-zero
#import "../../src/spec/serialised.typ": OPTION-KINDS, resolve-predicate, resolve-serialised

// --- predicates ---

#let below = resolve-predicate((column: "margin", op: "<", value: 0.05))
#assert.eq(below((margin: 0.03)), true)
#assert.eq(below((margin: 0.5)), false)

// A missing value satisfies nothing, rather than failing the comparison.
#assert.eq(below((other: 1)), false)

#for (op, yes, no) in (("<=", 0.05, 0.06), (">", 0.06, 0.05), (">=", 0.05, 0.04)) {
  let test = resolve-predicate((column: "margin", op: op, value: 0.05))
  assert.eq(test((margin: yes)), true)
  assert.eq(test((margin: no)), false)
}

#let equal = resolve-predicate((column: "region", op: "==", value: "North"))
#assert.eq(equal((region: "North")), true)
#assert.eq(equal((region: "South")), false)

#let unequal = resolve-predicate((column: "region", op: "!=", value: "North"))
#assert.eq(unequal((region: "South")), true)

// --- composition ---

// The keys are quoted because and, or, and not are Typst keywords; that is also
// how json() hands them back.
#let both = resolve-predicate((
  "and": (
    (column: "margin", op: "<", value: 0.05),
    (column: "region", op: "==", value: "North"),
  ),
))
#assert.eq(both((margin: 0.03, region: "North")), true)
#assert.eq(both((margin: 0.03, region: "South")), false)

#let either = resolve-predicate((
  "or": ((column: "units", op: ">", value: 100), (column: "region", op: "==", value: "South")),
))
#assert.eq(either((units: 5, region: "South")), true)
#assert.eq(either((units: 5, region: "North")), false)

#let negated = resolve-predicate(("not": (column: "region", op: "==", value: "North")))
#assert.eq(negated((region: "South")), true)
#assert.eq(negated((region: "North")), false)

// --- a whole specification ---

// This is the shape json() would hand back: no closures anywhere.
#let serialised = (
  kind: "display-table",
  data: (
    (product: "Bolt", region: "North", units: 1250, margin: 0.182),
    (product: "Nut", region: "North", units: 860, margin: 0.031),
  ),
  header: (title: "Regional sales", subtitle: none),
  stub: (rowname: "product", group: "region", label: none, indent: none),
  labels: (units: "Units", margin: "Margin"),
  formats: (
    (name: "format-integer", columns: "units"),
    (name: "format-percent", columns: "margin", decimals: 1),
  ),
  summaries: ((name: "aggregate-sum", label: "Subtotal", columns: ("units",)),),
  styles: ((
    style: (text: (weight: "bold")),
    part: "body",
    columns: "margin",
    rows: (column: "margin", op: "<", value: 0.05),
  ),),
  source-notes: ("Source: internal ledger.",),
)

#let spec = resolve-serialised(serialised, build-spec)

#assert.eq(spec.kind, "display-table")
#assert.eq(spec.columns, ("units", "margin"))
#assert.eq(spec.stub.rowname, "product")
#assert.eq(spec.labels.units, [Units])
#assert.eq(spec.formats.len(), 2)
#assert.eq(spec.summaries.len(), 1)
#assert.eq(spec.styles.len(), 1)
#assert.eq(spec.groups.map(group => group.label), ("North",))

// The formatter came back as a directive that formats as its named version
// does, resolved against the theme like any other: a named formatter reads
// number-group-separator, which defaults to a thin space.
#assert.eq(
  (formatter-for(spec.formats.first(), spec.options))(1250).integer,
  "1" + sym.space.thin + "250",
)

// And the whole thing renders through the same pipeline as a hand-built table.
#assert.eq(type(display-table(spec: spec)), content)

// --- substitutions and grand summaries, which a generator writes as data ---
//
// `test-serialised-surface.typ` runs the resolver for every key and fails when
// one produces no directive, so a deleted loop is caught already. What it cannot
// see is which directive came out: the two summary loops could swap their scope,
// or a substitution could lose its test, its columns or its replacement, and the
// count would be right either way.

#let blocks = resolve-serialised(
  (
    kind: "display-table",
    data: ((region: "North", units: 1250), (region: "South", units: none)),
    stub: (rowname: none, group: "region", label: none, indent: none),
    substitutions: ((test: "missing", columns: "units", replacement: "n/a"),),
    summaries: ((name: "aggregate-sum", label: "Subtotal", columns: ("units",), side: "top"),),
    "grand-summaries": ((name: "aggregate-sum", label: "Total", columns: ("units",), side: "bottom"),),
  ),
  build-spec,
)

#assert.eq(blocks.substitutions.len(), 1)
#assert.eq(blocks.substitutions.first().test, "missing")
#assert.eq(blocks.substitutions.first().columns, "units")

// The replacement is written as a string and arrives as content, since that is
// what a cell holds.
#assert.eq(blocks.substitutions.first().replacement, [n/a])

// The two summary loops answer for their own key alone, so neither can stand in
// for the other. The label names the row and the aggregation is read from a
// table of names, so the function is called rather than counted.
#assert.eq(blocks.summaries.len(), 1)
#assert.eq(blocks.summaries.first().scope, "group")
#assert.eq(blocks.summaries.first().functions.keys(), ("Subtotal",))
#assert.eq((blocks.summaries.first().functions.Subtotal)((1, 2)), 3)
#assert.eq(blocks.grand-summaries.len(), 1)
#assert.eq(blocks.grand-summaries.first().scope, "grand")
#assert.eq(blocks.grand-summaries.first().functions.keys(), ("Total",))
#assert.eq((blocks.grand-summaries.first().functions.Total)((1, 2)), 3)
// A side is written as a string and arrives as the alignment a document gives.
#assert.eq(blocks.summaries.first().side, top)
#assert.eq(blocks.grand-summaries.first().side, bottom)

// A substitution left without a replacement takes the same default the written
// directive takes. The resolver spells that default itself, so the two are
// independent, and this holds them equal rather than removing the duplication.
#let dashed = resolve-serialised(
  (
    kind: "display-table",
    data: ((units: none),),
    substitutions: ((test: "zero", columns: "units"),),
  ),
  build-spec,
)
#assert.eq(dashed.substitutions.first().test, "zero")
#assert.eq(dashed.substitutions.first().replacement, substitute-zero("units").replacement)

// --- the formatter options JSON cannot spell ---
//
// Most options pass through as written. Five cannot: `prefix`, `suffix`,
// `symbol` and `infinity` are content, and `position` is one of the two names a
// currency symbol takes, so each arrives as a string and is read into the value
// the formatter expects. Handed on as a string, a symbol was drawn as the
// characters of its own name, and a position was refused by the formatter it
// was written for.
//
// A resolved directive carries the formatter rather than the options it was
// built from, so each conversion is read where it shows: in the cell.

#let converted = resolve-serialised(
  (
    kind: "display-table",
    data: (price: (1234.5,), share: (0.5,), rate: (float.inf,)),
    formats: (
      (name: "format-currency", columns: "price", symbol: "EUR", position: "end"),
      (name: "format-number", columns: "share", prefix: "~", suffix: " of it"),
      (name: "format-number", columns: "rate", infinity: "inf"),
    ),
  ),
  build-spec,
)

// Looked up by the column it names rather than by position, so the assertions
// below do not depend on the order the formats were written in. A name the
// formats do not carry is a mistake in the test, and it says so here rather than
// failing inside the formatter.
#let cell-for(name) = {
  let directive = converted.formats.find(directive => directive.columns == name)
  assert(directive != none, message: "no format names the column " + name)
  (formatter-for(directive, converted.options))(converted.data.first().at(name))
}

// Read as the alignment `end`, the symbol follows the number, against a space
// that does not break. Left as the string "end", the formatter refuses it.
#assert.eq(cell-for("price").prefix, none)
#assert.eq(cell-for("price").suffix, sym.space.nobreak + [EUR])

// A prefix and a suffix are content wherever they are written, rather than the
// characters of a string set as a value.
#assert.eq(cell-for("share").prefix, [#"~"])
#assert.eq(cell-for("share").suffix, [#" of it"])

// An infinity is written as whatever the caller said to write, and it is the
// whole cell: there are no digits to pad a column against.
#assert.eq(cell-for("rate"), [#"inf"])

// These are every conversion the resolver declares. A new one that is added
// tomorrow arrives as a string with nothing to notice, so it is covered here or
// this fails.
#assert.eq(OPTION-KINDS.keys().sorted(), ("infinity", "pattern", "position", "prefix", "suffix", "symbol"))

// --- significant digits are nameable wherever the formatter takes them ---
//
// `format-percent` and `format-currency` forward `significant` to
// format-number, so a generator names it on either. The key was listed for
// format-number alone, which made the serialised path narrower than the
// directives it resolves to.

#let significant-spec = resolve-serialised(
  (
    kind: "display-table",
    data: ((margin: 0.18234, price: 1234.5),),
    formats: (
      (name: "format-percent", columns: "margin", significant: 2),
      (name: "format-currency", columns: "price", significant: 3),
    ),
  ),
  build-spec,
)

#let written(format, value) = {
  let cell = (formatter-for(format, significant-spec.options))(value)
  cell.integer + cell.separator + cell.fraction
}

#assert.eq(written(significant-spec.formats.first(), 0.18234), "18")
#assert.eq(written(significant-spec.formats.last(), 1234.5), "1" + sym.space.thin + "230")

// --- the entry point takes the serialised form directly ---

// No resolve-serialised call: display-table recognises data where a built
// specification would have a resolved column list.
#assert.eq(type(display-table(spec: serialised)), content)

// --- options sit on top of the theme, rather than replacing it ---

#import "../../src/theme/options.typ": option
#import "../../src/theme/presets.typ": theme-booktabs, theme-default

// The third argument to build-spec is the theme; passing the option set there
// silently dropped every rule the theme carries.
#let themed = resolve-serialised(
  (kind: "display-table", data: ((units: 1),), options: (row-striping: true)),
  build-spec,
  theme: theme-default(),
)
#assert.eq(option(themed.options, "row-striping"), true)
#assert.eq(option(themed.options, "table-border-top"), option(theme-default(), "table-border-top"))

// A caller's theme reaches the serialised path too.
#let booktabs = resolve-serialised(
  (kind: "display-table", data: ((units: 1),)),
  build-spec,
  theme: theme-booktabs(),
)
#assert.eq(option(booktabs.options, "cell-inset"), option(theme-booktabs(), "cell-inset"))

// --- a built specification is marked as such ---

// The entry point used to guess from a "columns" key, which a generator might
// reasonably send.
#assert.eq(spec.built, true)
#assert.eq(serialised.at("built", default: false), false)

// --- serialised row selectors accept what every other selector accepts ---

#assert.eq(resolve-predicate(auto), auto)
#assert.eq(resolve-predicate(1), 1)
#assert.eq(resolve-predicate((0, 2)), (0, 2))

// --- a gap is whatever the package calls missing ---

// An empty string is what a generator writes for NA, and it used to abort the
// compile by reaching the comparison.
#let compare = resolve-predicate((column: "margin", op: "<", value: 0.05))
#assert.eq(compare((margin: 0.03)), true)
#assert.eq(compare((margin: "")), false)
#assert.eq(compare((margin: none)), false)

// --- null asks whether a cell is empty ---

#let empty = resolve-predicate((column: "margin", op: "==", value: none))
#assert.eq(empty((margin: none)), true)
#assert.eq(empty((margin: "")), true)
#assert.eq(empty((margin: 0.03)), false)

#let present = resolve-predicate((column: "margin", op: "!=", value: none))
#assert.eq(present((margin: 0.03)), true)
#assert.eq(present((margin: none)), false)

// --- a spanner is selectable by the label the JSON gave it ---

#let spanned = resolve-serialised(
  (
    kind: "display-table",
    data: ((units: 1, revenue: 2),),
    spanners: ((label: "Metrics", columns: ("units", "revenue")),),
    styles: ((style: (fill: red), part: "column-spanners", spanners: ("Metrics",)),),
  ),
  build-spec,
)

#import "../../src/style.typ": build-index
#assert.eq(build-index(spanned).len(), 1)

// --- a single part name is accepted where an array is ---

#let titled = resolve-serialised(
  (
    kind: "display-table",
    data: ((units: 1),),
    header: (title: "Sales", subtitle: none),
    styles: ((style: (fill: red), part: "title", parts: "title"),),
  ),
  build-spec,
)
#assert.eq(build-index(titled).len(), 1)

// A combine pattern cannot be a closure in JSON, so it arrives as a template
// numbering its sources from one in `from` order.
#let combined = resolve-serialised(
  (
    kind: "display-table",
    data: (estimate: (1.234, -0.567), error: (0.021, 0.043)),
    combines: ((into: "effect", from: ("estimate", "error"), pattern: "{1} ({2})", label: "Effect"),),
    formats: ((name: "format-number", columns: "estimate", decimals: 2),),
  ),
  build-spec,
)
#assert.eq(combined.columns, ("effect",))
#assert.eq(combined.labels.effect, [Effect])

#let cells = column-cells(combined)
#assert(repr(slots-to-content(cells.first().first())).contains("1.23"))
#assert(repr(slots-to-content(cells.first().first())).contains("0.021"))
// A template splits like a closure: the values and the text between them.
#assert.eq(cells.first().first().kind, "compound")
#assert.eq(cells.first().first().pieces.map(piece => piece.kind), ("value", "glue", "value", "glue"))

// JSON has no `auto`, so a date pattern takes the string, and does not print it.
#let dated = resolve-serialised(
  (
    kind: "display-table",
    data: (on: ("2026-08-14T09:30:00+02:00",)),
    formats: ((name: "format-date", columns: "on", pattern: "auto"),),
  ),
  build-spec,
)
#assert.eq(slots-to-content(column-cells(dated).first().first()), [#"2026-08-14"])

// A serialised spanner may name its one column as a string, which JSON writes
// with no array round it.
#let single-spanner = resolve-serialised(
  (
    kind: "display-table",
    data: (city: ("Lyon",), price: (3,)),
    spanners: ((label: "Cost", columns: "price"),),
  ),
  build-spec,
)
#assert.eq(single-spanner.spanners.first().columns, ("price",))

// A `null` is how the serialised form says "not given", so a generator can write
// every location key and leave the ones a part does not take at `null`.
#display-table(spec: (
  kind: "display-table",
  data: ((units: 1),),
  footnotes: ((note: "n", locations: (
    part: "column-labels", columns: "units", rows: none, groups: none, spanners: none, notes: none, parts: none,
  )),),
  styles: ((style: (fill: "#ffffff"), part: "stubhead", columns: none, rows: none),),
))

// A `null` in a key that the part does take is the same "not given", so it
// gives the default that the `cells-*` function has for that argument.
#import "../../src/locations.typ" as locations
#let _null-location(cells) = {
  let written = cells()
  let given = (part: written.part)
  for key in written.keys() {
    if key not in ("kind", "part") { given.insert(key, none) }
  }
  let resolved = resolve-serialised(
    (kind: "display-table", data: ((units: 1),), footnotes: ((note: "n", locations: given),)),
    (data, directives, theme) => directives,
  ).first().locations
  for key in written.keys() {
    assert.eq(resolved.at(key), written.at(key), message: written.part + " " + key)
  }
}
#for cells in (
  locations.cells-body, locations.cells-stub, locations.cells-stubhead, locations.cells-row-groups,
  locations.cells-column-labels, locations.cells-column-spanners, locations.cells-title, locations.cells-summary,
  locations.cells-grand-summary, locations.cells-source-notes, locations.cells-footnotes,
) {
  _null-location(cells)
}

// `part` has a default too.
#assert.eq(
  resolve-serialised(
    (kind: "display-table", data: ((units: 1),), footnotes: ((note: "n", locations: (part: none)),)),
    (data, directives, theme) => directives,
  ).first().locations.part,
  "body",
)

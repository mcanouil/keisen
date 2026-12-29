// A serialised specification is resolved by the public constructors, so it gives
// the same directives, the same specification and the same table as the calls
// that a Typst author writes.

#import "../../lib.typ": *
#import "../../lib.typ" as keisen
#import "../../src/spec.typ": build-spec

#set page(width: auto, height: auto, margin: 0cm)

#let data = (
  (region: "North", city: "Oslo", units: 1250, price: 9.5, error: 0.4, code: "a"),
  (region: "North", city: "Bergen", units: none, price: 7.0, error: 0.2, code: "b"),
  (region: "South", city: "Rome", units: 0, price: 8.25, error: 0.3, code: "c"),
)

// Each key of the specification, beside the calls that say the same.
#let cases = (
  "header": ((title: "Sales", subtitle: 2026), (table-header(title: [Sales], subtitle: 2026),)),
  "stub": ((rowname: "city", label: "City"), (table-stub(rowname: "city", label: [City]),)),
  "row-groups": (
    ((label: "First", rows: (0, 1)), (label: 2, rows: 2)),
    (table-row-group([First], (0, 1)), table-row-group(2, 2)),
  ),
  "labels": ((units: "Units", region: "Region"), (columns-label(units: [Units], region: [Region]),)),
  "hidden": (("code",), (columns-hide("code"),)),
  "moves": (
    ((columns: ("region",), after: "units"), (columns: "units", before: "region")),
    (columns-move("region", after: "units"), columns-move("units", before: "region")),
  ),
  "spanners": (
    ((label: "Sold", columns: ("units", "region")), (label: "All", columns: "units", level: 2)),
    (table-spanner([Sold], ("units", "region")), table-spanner([All], "units", level: 2)),
  ),
  "widths": ((units: "3cm", region: "auto"), (columns-width((units: 3cm, region: auto)),)),
  "alignments": (
    ((alignment: "end", columns: "region"), (alignment: "center")),
    (columns-align(end, columns: "region"), columns-align(center)),
  ),
  "substitutions": (
    ((columns: "units", replacement: "n.a."), (test: "zero", columns: "units", rows: 2), (test: "missing")),
    (
      substitute-missing("units", replacement: [n.a.]),
      substitute-zero("units", rows: 2),
      substitute-missing(auto),
    ),
  ),
  "colours": (
    (
      (palette: ("#ffffff", "#08519c"), columns: "price", domain: (0, 10), reverse: true),
      (palette: "#08519c", columns: "units", rows: (0, 1), target: "text", missing: "#cccccc"),
      (palette: (("#ffffff", "0%"), ("#08519c", "100%")), columns: "error"),
    ),
    (
      data-colour((rgb("#ffffff"), rgb("#08519c")), columns: "price", domain: (0, 10), reverse: true),
      data-colour(rgb("#08519c"), columns: "units", rows: (0, 1), target: "text", missing: rgb("#cccccc")),
      data-colour(((rgb("#ffffff"), 0%), (rgb("#08519c"), 100%)), columns: "error"),
    ),
  ),
  "summaries": (
    ((name: "aggregate-sum", columns: "units", groups: 2, side: "top"), (name: "aggregate-mean", label: "Mean")),
    (
      summary-rows(functions: (Total: aggregate-sum), columns: "units", groups: 2, side: top),
      summary-rows(functions: (Mean: aggregate-mean)),
    ),
  ),
  "grand-summaries": (
    ((name: "aggregate-max", label: "Highest", columns: ("units",), side: "bottom"),),
    (grand-summary-rows(functions: (Highest: aggregate-max), columns: ("units",), side: bottom),),
  ),
  "source-notes": (("Source.", 2026), (table-source-note([Source.]), table-source-note(2026))),
)

#let resolved(key, value) = keisen._resolve-serialised(
  (kind: "display-table", data: data, ..((key): value)),
  (data, directives, theme) => directives,
)

#for (key, (value, directives)) in cases {
  assert.eq(resolved(key, value), directives, message: key)
}

// Three directives hold a value that does not compare: a combine holds a
// closure, and a style and a footnote name every key of a location.
#let combined = (
  (into: "cost", from: ("price", "error"), pattern: "{1} ({2})", label: "Cost"),
  (into: "both", from: ("units", "code"), pattern: "{2}{1}", "hide-sources": false),
)
#let styled = (
  (
    style: (
      text: (weight: "bold", fill: "#08519c", size: "9pt"),
      fill: "#eeeeee",
      align: "center + horizon",
      inset: (x: "4pt"),
      stroke: (bottom: "1pt"),
    ),
    columns: "units",
    rows: 0,
  ),
  (style: (fill: "#ffeeee"), part: "column-labels"),
)
#let noted = (
  (note: "Counted.", locations: (columns: "units", rows: 0)),
  (note: "Marked.", locations: ((part: "column-labels", columns: "units"), (part: "stub", rows: 1)), mark: "x"),
  (note: "Unmarked."),
)

#let calls = (
  ..cases.values().map(((value, directives)) => directives).flatten(),
  columns-combine("cost", ("price", "error"), (price, error) => [#price (#error)], label: [Cost]),
  columns-combine("both", ("units", "code"), (units, code) => [#code#units], hide-sources: false),
  table-style(
    style(
      text: (weight: "bold", fill: rgb("#08519c"), size: 9pt),
      fill: rgb("#eeeeee"),
      align: center + horizon,
      inset: (x: 4pt),
      stroke: (bottom: 1pt),
    ),
    locations: cells-body(columns: "units", rows: 0),
  ),
  table-style(style(fill: rgb("#ffeeee")), locations: cells-column-labels()),
  table-footnote([Counted.], locations: cells-body(columns: "units", rows: 0)),
  table-footnote([Marked.], locations: (cells-column-labels(columns: "units"), cells-stub(rows: 1)), mark: [x]),
  table-footnote([Unmarked.]),
  format-number("price", decimals: 1),
)

#let spec = (
  kind: "display-table",
  data: data,
  ..cases.pairs().map(((key, (value, directives))) => (key, value)).to-dict(),
  combines: combined,
  styles: styled,
  footnotes: noted,
  formats: ((name: "format-number", columns: "price", decimals: 1),),
)

// The folded specifications agree on all that compares. A closure and a location
// show in the table below.
#let folded = keisen._resolve-serialised(spec, build-spec)
#let written = build-spec(data, calls, (:))
#for key in written.keys().filter(key => key not in ("combines", "formats", "styles", "footnotes")) {
  assert.eq(folded.at(key), written.at(key), message: key)
}
#assert.eq(folded.styles.map(entry => entry.style), written.styles.map(entry => entry.style))
#assert.eq(folded.footnotes.map(entry => (entry.note, entry.mark)), written.footnotes.map(entry => (entry.note, entry.mark)))
#assert.eq(
  folded.combines.map(entry => entry.keys().filter(key => key != "pattern").map(key => entry.at(key))),
  written.combines.map(entry => entry.keys().filter(key => key != "pattern").map(key => entry.at(key))),
)

// And both draw a table of the same size.
#context assert.eq(measure(display-table(spec: spec)), measure(display-table(data, ..calls)))

// `null` means "not given", so the argument keeps its default, and a key that
// holds a list or a dictionary adds nothing.
#let table(..extra) = (kind: "display-table", data: data, ..extra.named())
#let empty = keisen._resolve-serialised(
  table(
    ..(
      "header",
      "stub",
      "row-groups",
      "labels",
      "hidden",
      "combines",
      "moves",
      "spanners",
      "widths",
      "alignments",
      "formats",
      "substitutions",
      "colours",
      "summaries",
      "grand-summaries",
      "styles",
      "footnotes",
      "source-notes",
      "options",
    )
      .map(key => (key, none))
      .to-dict(),
  ),
  (data, directives, theme) => (directives, theme),
)
#assert.eq(empty, ((), (:)))

#let null = (
  "header": (
    (title: "Sales", subtitle: none),
    table-header(title: [Sales]),
  ),
  "stub": (
    (rowname: "city", group: none, label: none, indent: none),
    table-stub(rowname: "city"),
  ),
  "moves": (
    ((columns: "units", before: none, after: "city"),),
    columns-move("units", after: "city"),
  ),
  "spanners": (
    ((label: "Sold", columns: "units", level: none),),
    table-spanner([Sold], "units"),
  ),
  "alignments": (((alignment: "end", columns: none),), columns-align(end)),
  "substitutions": (
    ((test: none, columns: none, rows: none, replacement: none),),
    substitute-missing(auto),
  ),
  "colours": (
    (
      (
        palette: "#08519c",
        columns: none,
        rows: none,
        domain: none,
        target: none,
        missing: none,
        reverse: none,
      ),
    ),
    data-colour(rgb("#08519c")),
  ),
  "summaries": (
    ((name: "aggregate-sum", label: none, columns: none, groups: none, side: none),),
    summary-rows(functions: (Total: aggregate-sum)),
  ),
  "grand-summaries": (
    ((name: "aggregate-sum", label: none, columns: none, groups: none, side: none),),
    grand-summary-rows(functions: (Total: aggregate-sum)),
  ),
  "footnotes": (((note: "N", locations: none, mark: none),), table-footnote([N])),
)
#for (key, (value, directive)) in null { assert.eq(resolved(key, value), (directive,), message: key) }

#let combine = resolved(
  "combines",
  ((into: "c", from: ("a", "b"), pattern: "{1}", label: none, "hide-sources": none),),
).first()
#assert.eq((combine.label, combine.hide-sources), (auto, true))

// A label and a width belong to a column that the author names, so `null` there
// is a value: a blank label, and an automatic width.
#assert.eq(resolved("labels", (units: none)), (columns-label(units: none),))
#assert.eq(resolved("widths", (units: none)), (columns-width((units: auto)),))

// In a style, `null` is "not given" too, except for a fill and a stroke: there
// it says no fill and no rule, over an earlier style.
#let properties(style) = resolved("styles", ((style: style),)).first().style
#assert.eq(properties(none), (:))
#assert.eq(properties((align: none, inset: none, text: none)), (:))
#assert.eq(properties((fill: none, stroke: none)), (fill: none, stroke: none))
#assert.eq(properties((inset: (x: none, y: "2pt"))), (inset: (y: 2pt)))
#assert.eq(properties((text: (fill: none, size: none, weight: "bold"))), (text: (weight: "bold")))
#assert.eq(properties((stroke: (paint: none, thickness: "2pt", dash: none))), (stroke: (thickness: 2pt)))
#assert.eq(properties((stroke: (bottom: none))), (stroke: (bottom: none)))

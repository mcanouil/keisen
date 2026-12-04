// A format that names the group column formats the group labels. A label is one
// value shared by many rows, so only a directive over the whole column reaches
// it, and only one that names the column: a blanket `auto` format was written
// for the body.

#import "../../lib.typ": (
  aggregate-sum, cells-row-groups, columns-combine, format, format-cell, format-integer, format-nanoplot, format-number, nanoplot-line,
  substitute-missing, substitute-zero, summary-rows, table-row-group, table-stub,
)
#import "../../src/locations.typ": expand
#import "../../src/render/layout.typ": column-cells, group-labels, slots-to-content, stub-cells
#import "../../src/spec.typ": build-spec
#import "../../src/spec/serialised.typ": resolve-serialised

#let data = (
  section: ("Revenue", "Revenue", "Costs"),
  line: ("Sales", "Services", "Staff"),
  amount: (10, 20, -5),
)
#let years = (year: (2025, 2025, 2026), amount: (1, 2, 3))
#let stub = table-stub(rowname: "line", group: "section")
#let labels(store, ..directives) = group-labels(build-spec(store, directives.pos(), (:)))

// Without a format, a label renders as the data holds it.
#assert.eq(labels(data, stub), ([Revenue], [Costs]))

// A format naming the group column reaches its labels, alone or in an array.
#assert.eq(labels(data, stub, format("section", upper)), ([REVENUE], [COSTS]))
#assert.eq(labels(data, stub, format(("section", "line"), upper)), ([REVENUE], [COSTS]))

// A selector that does not name the column leaves the labels alone.
#assert.eq(labels(data, stub, format(auto, upper)), ([Revenue], [Costs]))
#assert.eq(labels(data, stub, format(name => true, upper)), ([Revenue], [Costs]))

// A label has no row, so a format aimed at rows does not reach it.
#assert.eq(labels(data, table-stub(rowname: "section", group: "section"), format("section", upper, rows: 0)), (
  [Revenue],
  [Costs],
))

// The last directive that reaches a label wins, as in the body.
#assert.eq(labels(data, stub, format("section", upper), format("section", lower)), ([revenue], [costs]))

// A derived label is a string, so the formatter reads the value of the first
// row of the group: the integer, not "2025".
#assert.eq(
  labels(years, table-stub(group: "year"), format-integer("year", group-separator: ",")),
  ([2,025], [2,026]),
)
#assert.eq(labels(years, table-stub(group: "year"), format-number(auto)), ([2025], [2026]))

// A group value that is missing takes the substitution that names the column.
#assert.eq(
  labels(
    (section: ("", "", "Costs"), amount: (1, 2, 3)),
    table-stub(group: "section"),
    substitute-missing("section", replacement: [Other]),
  ),
  ([Other], [Costs]),
)

// One column as both row name and group: both read the same format.
#let shared = build-spec(data, (table-stub(rowname: "section", group: "section"), format("section", upper)), (:))
#assert.eq(group-labels(shared), ([REVENUE], [COSTS]))
#assert.eq(stub-cells(shared), ([REVENUE], [REVENUE], [COSTS]))

// A row format on a column that only groups the rows is refused, see
// tests/expect-fail/format-*-group-column.typ. The same column as row name has
// rows to format, so the directive is kept.
#for directive in (
  format("section", upper, rows: 0),
  format-cell("section", row => row.section),
  format-nanoplot("section", plot: nanoplot-line()),
) {
  let spec = build-spec(data, (table-stub(rowname: "section", group: "section"), directive), (:))
  assert.eq(spec.formats.len(), 1)
}

// The same holds for a substitution with a rows selector: refused on a column
// that only groups the rows, kept where the column has row cells.
#for spec in (
  build-spec(data, (table-stub(rowname: "section", group: "section"), substitute-missing("section", rows: 0)), (:)),
  build-spec(data, (stub, substitute-missing(("section", "amount"), rows: 0)), (:)),
  build-spec(
    data,
    (
      table-stub(group: "section"),
      columns-combine("tag", ("section", "line"), (section, line) => [#section / #line]),
      substitute-zero("section", rows: 0),
    ),
    (:),
  ),
) {
  assert.eq(spec.substitutions.len(), 1)
}

// A group column that feeds a combined column still has row cells, so a row
// format on it is kept and reaches those cells.
#let combined = build-spec(
  data,
  (
    table-stub(group: "section"),
    columns-combine("tag", ("section", "line"), (section, line) => [#section / #line]),
    format-cell("section", row => upper(row.section)),
  ),
  (:),
)
#assert(repr(slots-to-content(column-cells(combined).first().first())).contains("REVENUE"))

// A row format that also names a column with cells is kept for that column, and
// the labels stay as they are.
#let mixed = build-spec(data, (stub, format(("section", "amount"), repr, rows: 0)), (:))
#assert.eq(group-labels(mixed), ([Revenue], [Costs]))
#assert.eq(slots-to-content(column-cells(mixed).first().first()), [10])

// A declared group is labelled by hand, and no column holds it.
#assert.eq(
  labels(data, table-stub(rowname: "line"), table-row-group([Top], (0, 1)), format("line", upper)),
  ([Top],),
)

// Summaries and locations select the raw label, so formatting the display does
// not change which group "Revenue" names.
#let summarised = build-spec(
  data,
  (
    stub,
    format("section", upper),
    summary-rows(functions: (Subtotal: aggregate-sum), columns: "amount", groups: "Revenue"),
  ),
  (:),
)
#assert.eq(summarised.groups.first().label, "Revenue")
#assert.eq(expand(cells-row-groups(groups: "Revenue"), summarised).map(address => address.row), (0,))

// The serialised form lands in the same directives.
#let serialised = resolve-serialised(
  (
    data: years,
    stub: (rowname: none, group: "year", label: none, indent: none),
    formats: ((name: "format-integer", columns: "year", group-separator: ","),),
  ),
  build-spec,
)
#assert.eq(group-labels(serialised), ([2,025], [2,026]))

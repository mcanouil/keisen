// With no row-name column, a summary label took the first column's cell and the
// value computed there disappeared, even when the directive named the column.
// A directive that names it now gives the label a column of its own.

#import "../../lib.typ": (
  aggregate-count, aggregate-sum, cells-grand-summary, cells-summary, columns-move, grand-summary-rows, summary-rows,
  table-row-group, table-stub,
)
#import "../../src/locations.typ": expand
#import "../../src/parts/summaries.typ": label-column, summary-values
#import "../../src/spec.typ": build-spec

#let data = (units: (10, 20, 30), price: (1, 2, 3))
#let total(columns) = grand-summary-rows(functions: (Total: aggregate-sum), columns: columns)
#let spec(..directives) = build-spec(data, directives.pos(), (:))

#assert(label-column(spec(total("units"))))
#assert(label-column(spec(total(("units", "price")))))
#assert(not label-column(spec(total(auto))))
#assert(not label-column(spec(total(name => true))))
#assert(not label-column(spec(total("price"))))
#assert(not label-column(spec(table-stub(rowname: "price"), total("units"))))
// The first column is the first one shown, not the first in the data.
#assert(label-column(spec(columns-move("price", before: "units"), total("price"))))

// A leading year column under `columns: auto` gains no label column, and so no
// sum of years.
#assert(not label-column(build-spec((year: (2024, 2025), units: (1, 2)), (total(auto),), (:))))

// Naming the first column gains nothing when no aggregate has a value there,
// so the label stays in it.
#let words = (region: ("n", "s"), units: (1, 2))
#let named = ("region", "units")
#assert(not label-column(build-spec(words, (total(named),), (:))))
#assert(label-column(build-spec(words, (grand-summary-rows(functions: (Count: aggregate-count), columns: named),), (:))))
#assert(not label-column(spec(grand-summary-rows(functions: (:), columns: "units"))))

// A group summary asks the same question of the groups it covers, and one group
// with a value is enough.
#let partial = (units: (none, 20, 30), price: (1, 2, 3))
#let grouped(groups) = build-spec(
  partial,
  (
    table-row-group("First", 0),
    table-row-group("Rest", (1, 2)),
    summary-rows(functions: (Subtotal: aggregate-sum), columns: "units", groups: groups),
  ),
  (:),
)
#assert(label-column(grouped(auto)))
#assert(label-column(grouped("Rest")))
#assert(not label-column(grouped("First")))
#assert.eq(summary-values(grouped(auto)).groups.last().first().values, (units: decimal("50")))

// A directive that does not name the first column leaves its cell blank.
#let mixed = summary-values(spec(total(auto), total(("units", "price")))).grand
#assert.eq(mixed.first().values.keys(), ("price",))
#assert.eq(mixed.last().values, (units: decimal("60"), price: decimal("6")))

// The label has an address of its own, and the total keeps the column's.
#let addresses(columns) = expand(cells-grand-summary(columns: columns), spec(total("units"))).map(cell => cell.column)
#assert.eq(addresses(none), (none,))
#assert.eq(addresses("units"), ("units",))
#assert.eq(addresses(auto), ("units", "price", none))
#assert.eq(expand(cells-summary(columns: none), grouped(auto)).map(cell => cell.column), (none, none))

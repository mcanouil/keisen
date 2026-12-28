// A weight in a style wins over the weight that keisen gives a label. Each table
// has a label wider than everything else, so the table width shows the weight.

#import "/lib.typ": *

#let wide = [MMMMMMMMMMMMMMMMMMMM]
#let data = (id: ("a",), region: ("r",), x: (1,))

#let regular = style(text: (weight: "regular"))
#let bold = style(text: (weight: "bold"))
#let filled = style(fill: aqua)

#let build(directives, location, options, styled) = display-table(
  data,
  ..directives,
  ..if styled == none {
    ()
  } else {
    (table-style(styled, locations: location),)
  },
  table-options(..options),
)

#let cases = (
  "title": (
    (table-header(title: wide),),
    cells-title(parts: "title"),
    (:),
  ),
  "column labels": (
    (columns-label(x: wide),),
    cells-column-labels(columns: "x"),
    (:),
  ),
  "stubhead": (
    (table-stub(rowname: "id", label: wide),),
    cells-stubhead(),
    (:),
  ),
  "spanner": (
    (table-spanner(wide, ("x",)),),
    cells-column-spanners(),
    (:),
  ),
  "row names": (
    (table-stub(rowname: "id"), columns-label(id: [])),
    cells-stub(),
    ("stub-weight": "bold"),
  ),
  "group label": (
    (table-stub(group: "region"), format("region", value => wide)),
    cells-row-groups(),
    (:),
  ),
  "summary label beside a stub": (
    (
      table-stub(rowname: "id"),
      grand-summary-rows(
        functions: (MMMMMMMMMMMMMMMMMMMM: aggregate-sum),
        columns: "x",
      ),
    ),
    cells-grand-summary(),
    (:),
  ),
  "summary label in a label column": (
    (
      summary-rows(
        functions: (MMMMMMMMMMMMMMMMMMMM: aggregate-sum),
        columns: "id",
      ),
      table-stub(group: "region"),
    ),
    cells-summary(),
    (:),
  ),
)

#context {
  let wrong = ()
  for (name, (directives, location, options)) in cases {
    let width(styled) = {
      measure(build(
        directives,
        location,
        options,
        styled,
      )).width
    }
    let plain = width(none)
    if width(regular) >= plain { wrong.push(name + ": regular") }
    if width(bold) != plain { wrong.push(name + ": bold by default") }
    if width(filled) != plain { wrong.push(name + ": fill only") }
  }
  assert.eq(wrong, ())
}

// Markup inside a label keeps its own emphasis over a regular style.
#context {
  let width(label) = {
    measure(build(
      (columns-label(x: label),),
      cells-column-labels(columns: "x"),
      (:),
      regular,
    )).width
  }
  assert(width([*#wide*]) > width(wide))
}

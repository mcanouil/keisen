// A plot cell can hold more than its plot: a stub indent, the text of a combined
// column, or a mark that a show rule enlarges. None of them moves the plot to a
// line of its own.

#import "/lib.typ": *

#let data = (
  trend: ((1, 3, 2), (2, 1, 3)),
  name: ("a", "b"),
  level: (0, 2),
  other: ("x", "y"),
)
#let plot(column) = format-nanoplot(column, plot: nanoplot-line(), width: 4em)

#let stubbed(indent, ..more) = measure(display-table(
  data,
  table-stub(rowname: "trend", indent: indent),
  plot("trend"),
  ..if indent == none { (columns-hide("level"),) },
  ..more,
))

#let combined(..more) = measure(display-table(
  data,
  columns-hide(("level", "other")),
  plot("trend"),
  columns-combine("trend", ("trend", "name"), (trend, name) => [#trend #name]),
  ..more,
))

#let separate(..more) = measure(display-table(data, columns-hide(("level", "other")), plot("trend"), ..more))

#context {
  for (case, width) in (automatic: (), fixed: (columns-width((trend: 9em)),)) {
    assert.eq(stubbed("level", ..width).height, stubbed(none, ..width).height, message: "indent, " + case)
    assert.eq(combined(..width).height, separate(..width).height, message: "combine, " + case)
  }
  let fixed = columns-width((trend: 9em))
  assert.eq(stubbed("level", fixed).width, stubbed(none, fixed).width)
  assert.eq(combined(fixed).width, 9em.to-absolute())
}

#[
  #show table.cell: set text(size: 20pt)
  #context {
    let noted(column) = measure(display-table(
      data,
      columns-hide(("level", "name")),
      plot("trend"),
      table-footnote([A note.], locations: cells-body(columns: column, rows: 0)),
    ))
    // A wrapped mark adds a line of 20pt; a mark beside the plot adds only the
    // difference between the two line heights.
    let taller = noted("trend").height - noted("other").height
    assert(taller < 5pt, message: "show rule: " + repr(taller))
  }
]

// A plot wider than its share of the page keeps its column, and the text beside
// it wraps.
#let wide = (
  kind: "nanoplot-renderer",
  draw: (value, domain: none, width: none, height: none) => context [#metadata((
      x: here().position().x,
      width: width.to-absolute(),
    ))<plot>],
  readings: value => value,
  axis: none,
)

#block(width: 10cm)[
  #context [#metadata(here().position().x)<left>]
  #display-table(
    (text: ("A long description that has to wrap over several lines beside the plot", "Short"), trend: ((1, 2),) * 2),
    format-nanoplot("trend", plot: wide, width: 15em),
  )
]

#context {
  let right = query(<left>).first().value + 10cm
  for found in query(<plot>).map(entry => entry.value) {
    assert(found.x + found.width < right, message: repr((found, right)))
  }
}

// A column label wider than the plot wraps to it.
#context {
  let width(..more) = measure(display-table((trend: ((1, 2),)), plot("trend"), ..more)).width
  assert.eq(width(columns-label(trend: [A label much wider than the plot])), width())
}

// A show rule that reaches the probe table does not widen a plot column that
// holds the plot alone: it is as wide as one `columns-width` fixes at the plot
// and its inset.
#let plain(..more) = measure(display-table(
  (name: ("a",), trend: ((1, 2),)),
  plot("trend"),
  ..more,
)).width
#let same-as-fixed(case) = context assert.eq(plain(), plain(columns-width((trend: 5em))), message: case)

#[
  #show table: it => pad(1em, it)
  #same-as-fixed("show table")
]
#[
  #show table.cell.where(x: 0): set text(size: 20pt)
  #same-as-fixed("show table.cell by position")
]

// Where the cells hold more than the plot, what a wrapper adds to every table is
// taken off the probe, so the table grows by the wrapper alone.
#let noted() = display-table(
  (name: ("a",), trend: ((1, 2),), other: ("x",)),
  plot("trend"),
  table-footnote([A note.], locations: cells-body(columns: "trend")),
)
#context {
  let bare = measure(noted()).width
  [
    #show table: it => pad(1em, it)
    #context assert.eq(measure(noted()).width, bare + 2em.to-absolute(), message: "wrapper")
  ]
}

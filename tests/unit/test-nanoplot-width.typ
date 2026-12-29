// A nanoplot column sizes itself: the plot's width plus the cell inset on both
// sides, unless `columns-width` names it, in which case the plot gets what the
// inset leaves.

#import "../../lib.typ": display-table, format-nanoplot, nanoplot-line, table-options
#import "../../src/format/apply.typ": content-width, widest-nanoplot
#import "../../src/format/nanoplot.typ": nanoplot-cell

#set page(width: auto, height: auto, margin: 20pt)

#let directive = format-nanoplot("trend", plot: nanoplot-line(), width: 4em)
#assert.eq(content-width(directive, auto, 0.5em), 4em)
#assert.eq(content-width(directive, 6em, 0.5em), 5em)
// The horizontal inset is what counts.
#assert.eq(content-width(directive, 6em, (x: 0.5em, y: 2pt)), 5em)
#context {
  let table = display-table(
    (trend: ((1, 2, 3), (3, 2, 1))),
    format-nanoplot("trend", plot: nanoplot-line(), width: 4em),
    table-options(cell-inset: (y: 0.4em)),
  )
  assert.eq(measure(table).width, 4em.to-absolute() + 10pt)
}
// A side wins over `x`, and each side is read on its own.
#assert.eq(content-width(directive, 8em, (left: 0.5em, right: 2em)), 5.5em)
// The widest plot names the axis.
#let wide = format-nanoplot("trend", plot: nanoplot-line(), width: 6em)
#assert.eq(widest-nanoplot((directive, wide, directive)), wide)

// Widths in mixed units are compared at the table font size, so the order of the
// directives does not change the result. 4em is 44pt at 11pt, and 80pt at 20pt.
#let in-points = format-nanoplot("trend", plot: nanoplot-line(), width: 60pt)
#let both-parts = format-nanoplot("trend", plot: nanoplot-line(), width: 2em + 10pt)
#context {
  assert.eq(widest-nanoplot((directive, in-points)), in-points)
  assert.eq(widest-nanoplot((in-points, directive)), in-points)
  assert.eq(widest-nanoplot((directive, both-parts)), directive)
  assert.eq(widest-nanoplot((both-parts, directive)), directive)
}
// Widths that order the same way at any font size need no context.
#let larger = format-nanoplot("trend", plot: nanoplot-line(), width: 4em + 10pt)
#assert.eq(widest-nanoplot((larger, directive)), larger)
#assert.eq(widest-nanoplot((directive, larger)), larger)

// The track holds the widest plot, against the table font size.
#for (size, plot-width) in ((11pt, 60pt), (20pt, 80pt)) {
  context {
    let data = (trend: ((1, 2, 3), (3, 2, 1)))
    let narrow = format-nanoplot("trend", plot: nanoplot-line(), width: 4em, rows: (0,))
    let broad = format-nanoplot("trend", plot: nanoplot-line(), width: 60pt, rows: (1,))
    let sized = table-options(table-font-size: size)
    assert.eq(measure(display-table(data, narrow, broad, sized)).width, plot-width + size)
    assert.eq(measure(display-table(data, broad, narrow, sized)).width, plot-width + size)
  }
}

#context {
  let table = display-table(
    (trend: ((1, 2, 3), (3, 2, 1))),
    format-nanoplot("trend", plot: nanoplot-line(), width: 4em),
  )
  assert.eq(measure(table).width, 5em.to-absolute() + 0pt)
}

// A set table width does not stretch a nanoplot column: the plot, in the last
// column, starts one plot and one inset before the end of the table.
#let probe = (
  kind: "nanoplot-renderer",
  draw: (value, domain: none, width: none, height: none) => context [#metadata(here().position().x)<at>],
  readings: value => value,
  axis: none,
)
#display-table(
  (name: ("a",), trend: ((1, 2),)),
  format-nanoplot("trend", plot: probe, width: 4em),
  table-options(table-width: 20em),
)
#context assert.eq(
  query(<at>).first().value,
  20pt + 15.5em.to-absolute(),
)

// A named column width boxes the cell at the content width, which is the width
// the plot is drawn at, not at the plot's own `width`.
#context {
  let cell = nanoplot-cell(directive.nanoplot, (1, 3), content-width(directive, 6em, 0.5em))
  assert.eq(measure(cell((1, 2, 3))).width, 5em.to-absolute())
}

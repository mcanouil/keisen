// A footnote mark on a plot cell sits beside the plot: the row keeps the height
// it has with the mark on a text cell. An automatic column grows by the mark, and
// a `columns-width` column keeps its width and draws a narrower plot.

#import "/lib.typ": *

#let data = (
  name: ("a", "b"),
  trend: ((1, 3, 2), (2, 1, 3)),
  share: (80, 40),
  next: ("x", "y"),
)
#let line = format-nanoplot("trend", plot: nanoplot-line(), width: 4em)
#let bar = format-nanoplot("share", plot: nanoplot-value-bar(), width: 6em)
#let note(..locations) = table-footnote(
  [A note.],
  locations: locations.pos().first(),
)

#let tables = (
  line: (line, "trend", columns-width((trend: 6em)), "share"),
  bar: (bar, "share", columns-width((share: 8em)), "trend"),
)

#context {
  for (key, (plot, column, fixed, other)) in tables {
    let data = data
    let _ = data.remove(other)
    for (case, more) in (automatic: (), fixed: (fixed,)) {
      let on-text = measure(display-table(data, plot, ..more, note(cells-body(
        columns: "next",
        rows: 0,
      ))))
      let on-plot = measure(display-table(data, plot, ..more, note(cells-body(
        columns: column,
        rows: 0,
      ))))
      assert.eq(
        on-plot.height,
        on-text.height,
        message: key + " " + case + " height",
      )
      if case == "fixed" {
        assert.eq(on-plot.width, on-text.width, message: key + " fixed width")
      }
    }
    let stubbed(location) = measure(display-table(
      data,
      table-stub(rowname: column),
      plot,
      note(location),
    ))
    assert.eq(
      stubbed(cells-stub(rows: 0)).height,
      stubbed(cells-body(columns: "next", rows: 0)).height,
      message: key + " stub height",
    )
  }
}

// A combined cell holds text beside its plot, so its column grows by the mark
// as any automatic column does.
#context {
  let combined(..more) = measure(display-table(
    (share: (80, 40), name: ("a", "b")),
    format-nanoplot("share", plot: nanoplot-value-bar(), width: 6em),
    columns-hide("name"),
    columns-combine("share", ("share", "name"), (
      share,
      name,
    ) => [#name #share]),
    ..more,
  ))
  assert(combined(note(cells-body(columns: "share", rows: 0))).width > combined().width)
}

// Every plot of a column stays in one line, whatever its alignment and whichever
// rows carry a mark, and a fixed column takes the mark from the plot.
#let probe = (
  kind: "nanoplot-renderer",
  draw: (value, domain: none, width: none, height: none) => rect(
    width: width,
    height: height,
  ),
  readings: value => value,
  axis: (domain: none, width: none, side: none) => box(rect(
    width: width,
    height: 1pt,
  )),
)

#let placed(key, body) = [
  #show rect: it => context [#metadata((
      x: here().position().x,
      width: measure(it).width,
    ))#label(key)#it]
  #body
]

#let aligned(..more) = display-table(
  (name: data.name, trend: data.trend, next: data.next),
  format-nanoplot("trend", plot: probe, width: 4em),
  columns-align(end, columns: "trend"),
  ..more,
)

#placed("marked", aligned(
  table-footnote([One.], locations: cells-body(columns: "trend", rows: 0)),
  table-footnote([Two.], locations: cells-body(columns: "trend", rows: 0)),
))
#placed("narrowed", aligned(
  columns-width((trend: 6em)),
  note(cells-body(columns: "trend", rows: 1)),
))

#context {
  for key in ("marked", "narrowed") {
    let found = query(label(key)).map(entry => entry.value)
    assert.eq(found.len(), 4, message: key)
    assert.eq(
      found.map(entry => entry.x).dedup().len(),
      1,
      message: key + " x: " + repr(found),
    )
    assert.eq(
      found.map(entry => entry.width).dedup().len(),
      1,
      message: key + " widths: " + repr(found),
    )
  }
  assert(query(<narrowed>).first().value.width < 6em.to-absolute() - 10pt)
}

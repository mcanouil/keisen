// A plot is drawn in the table's text and keeps only the colour of a style,
// wherever it sits, so a weight or a font does not change the room a plot gives
// its labels, and every row of a column keeps one track.

#import "/lib.typ": *

#let styles = (
  (weight: "bold"),
  (font: "DejaVu Sans Mono"),
  (weight: "bold", font: "DejaVu Sans Mono", fill: red, size: 16pt),
)

// Every row holds the high of the domain, so each bar is as wide as its track.
#let data = (name: ("a", "b", "c", "d"), share: (80, 80, 80, 80))
#let plot = format-nanoplot("share", plot: nanoplot-value-bar(), width: 6em)

#let bars(key, body) = [
  #show rect: it => [#metadata((width: it.width, fill: it.fill))#label(key)#it]
  #body
]

#let styled(location) = {
  styles.enumerate().map(((row, text)) => table-style(style(text: text), locations: location(row + 1)))
}

#bars("body", display-table(data, plot, ..styled(row => cells-body(columns: "share", rows: row))))
#bars("stub", display-table(data, table-stub(rowname: "share"), plot, ..styled(row => cells-stub(rows: row))))
#bars("stub-weight", display-table(data, table-stub(rowname: "share"), plot, table-options(stub-weight: "bold")))

#let beside = context [#metadata(text.weight)<beside>x]
#bars("combined", display-table(
  data,
  plot,
  columns-combine("name", ("name", "share"), (name, share) => [#beside #share]),
  ..styled(row => cells-body(columns: "name", rows: row)),
))

#bars("shown", {
  show table.cell.where(y: 2): set text(weight: "bold", font: "DejaVu Sans Mono")
  display-table(data, plot)
})

#context {
  let plain = query(<body>).first().value.width
  for key in ("body", "stub", "stub-weight", "combined", "shown") {
    let widths = query(label(key)).map(entry => entry.value.width)
    assert.eq(widths, (plain,) * 4, message: key + " tracks: " + repr(widths))
  }
  for key in ("body", "stub", "combined") {
    assert.eq(query(label(key)).last().value.fill, red, message: key)
  }
  let weights = query(<beside>).map(entry => entry.value)
  assert.eq(weights, ("regular", "bold", "regular", "bold"))
}

#let probe = (
  kind: "nanoplot-renderer",
  draw: (value, domain: none, width: none, height: none) => context [#metadata((
      stroke: text.stroke,
      tracking: text.tracking,
      number-width: text.number-width,
    ))<probe>],
  readings: value => value,
  axis: none,
)

#display-table(
  (trend: ((1, 2),)),
  format-nanoplot("trend", plot: probe),
  table-style(
    style(text: (stroke: 1pt, tracking: 2pt, number-width: "tabular")),
    locations: cells-body(),
  ),
)

#context assert.eq(
  query(<probe>).map(entry => entry.value),
  ((stroke: none, tracking: 0pt, number-width: auto),),
)

// "pnum" changes the width of a digit in the default font, "kern" and "liga" are
// on unless something turns them off.
#let features = (
  ("pnum",),
  (pnum: 1, smcp: 1),
  (kern: 0, liga: 0),
)

#let measured = (
  kind: "nanoplot-renderer",
  draw: (value, domain: none, width: none, height: none) => context [#metadata(
      measure([AVAVA Ty ffl 8011]).width,
    )<sample>],
  readings: value => value,
  axis: none,
)

#let featured(data, plot) = display-table(
  data,
  plot,
  ..features.enumerate().map(((row, given)) => table-style(
    style(text: (features: given)),
    locations: cells-body(columns: plot.columns, rows: row + 1),
  )),
)

#bars("features", featured(data, plot))

#let trends = (trend: ((1, 2),) * 4)
#let check-samples(body) = [
  #body
  #context {
    let widths = query(selector(<sample>).before(here())).slice(-4).map(entry => entry.value)
    assert.eq(widths, (widths.first(),) * 4, message: "samples: " + repr(widths))
  }
]

#check-samples(featured(trends, format-nanoplot("trend", plot: measured)))
#[
  #set text(features: (smcp: 1, kern: 0))
  #check-samples(featured(trends, format-nanoplot("trend", plot: measured)))
]
#[
  #set text(kerning: false, ligatures: false, number-width: "proportional")
  #check-samples(display-table(
    trends,
    format-nanoplot("trend", plot: measured),
    table-style(
      style(text: (features: (kern: 1, liga: 1, pnum: 0, tnum: 1))),
      locations: cells-body(rows: 1),
    ),
  ))
]
#[
  #set text(stylistic-set: 2, alternates: true, number-type: "old-style")
  #check-samples(display-table(
    trends,
    format-nanoplot("trend", plot: measured),
    table-style(
      style(text: (features: ("ss01", "ss02", "salt", "zero", "frac", "onum"))),
      locations: cells-body(rows: 1),
    ),
  ))
]

#context {
  let widths = query(<features>).map(entry => entry.value.width)
  assert.eq(widths, (widths.first(),) * 4, message: "features tracks: " + repr(widths))
}

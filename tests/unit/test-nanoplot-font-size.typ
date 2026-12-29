// A plot cell is drawn at the table font size: its width, its height and the
// text inside it. A size in a style does not change it, so the plot stays in the
// track of its column and each row keeps the scale of the column.

#import "/lib.typ": *

// A renderer that records what reaches its cells and its axis. It is also a
// custom renderer, so it shows that `draw` needs nothing new.
#let probe(key) = (
  kind: "nanoplot-renderer",
  draw: (value, domain: none, width: none, height: none) => layout(
    box-size => [#metadata((
        width: box-size.width,
        height: box-size.height,
        size: text.size,
        fill: text.fill,
        weight: text.weight,
        font: text.font,
      ))#label(key)],
  ),
  readings: value => value,
  axis: (domain: none, width: none, side: none) => context [#metadata(
      text.size,
    )#label(key + "-axis")],
)

#let data = (name: ("a", "b"), trend: ((1, 2, 3), (3, 2, 1)))

#let build(key, ..extra) = display-table(
  data,
  format-nanoplot("trend", plot: probe(key), width: 4em, height: 0.8em),
  ..extra,
)

#let styled(..properties) = table-style(
  style(..properties),
  locations: cells-body(columns: "trend", rows: 0),
)

#build("plain")
#build("larger", styled(text: (size: 22pt)))
#build("smaller", styled(text: (size: 6pt)))
#build("relative", styled(text: (size: 1.5em)))
#build("option", table-options(table-font-size: 8pt))
#build("option-styled", table-options(table-font-size: 8pt), styled(text: (
  size: 22pt,
)))
#build("named", columns-width((trend: 7em)), styled(text: (size: 22pt)))
#build("other", styled(text: (
  fill: red,
  weight: "bold",
  font: "DejaVu Sans Mono",
)))
#[
  #show table.cell: set text(size: 6pt)
  #build("shown")
]
#display-table(
  data,
  table-stub(rowname: "trend"),
  format-nanoplot("trend", plot: probe("stub"), width: 4em, height: 0.8em),
  table-style(style(text: (size: 22pt)), locations: cells-stub(rows: 0)),
)

#let check-plots(key, size, width: 4em, columns: 2) = {
  let seen = query(label(key)).map(entry => entry.value)
  assert.eq(seen.len(), columns, message: key)
  for plot in seen {
    assert.eq(plot.size, size, message: key + ": text size " + repr(plot.size))
    assert.eq(
      plot.width,
      size * width.em,
      message: key + ": width " + repr(plot.width),
    )
    assert.eq(
      plot.height,
      size * 0.8,
      message: key + ": height " + repr(plot.height),
    )
  }
}

#context {
  let body = text.size
  for key in ("plain", "larger", "smaller", "relative", "shown", "stub") {
    check-plots(key, body)
  }
  for key in ("option", "option-styled") { check-plots(key, 8pt) }
  // A named column leaves the plot what the inset of 0.5em on each side does not
  // take.
  let named = query(<named>).map(entry => entry.value)
  assert.eq(named.map(plot => plot.width), (6 * body,) * 2)
  for (key, size) in (
    ("plain", body),
    ("larger", body),
    ("shown", body),
    ("option", 8pt),
  ) {
    let sizes = query(label(key + "-axis")).map(entry => entry.value)
    assert.eq(sizes, (size, size), message: key + " axis: " + repr(sizes))
  }
}

#context {
  let (first, second) = query(<other>).map(entry => entry.value)
  assert.eq(first.fill, red)
  assert.eq(first.weight, "bold")
  assert.eq(first.font, "dejavu sans mono")
  assert.eq(second.fill, text.fill)
  assert.eq(second.weight, "regular")
}

#[
  #show rect: it => [#metadata(it.width)<bar>#it]
  #display-table(
    (name: ("a", "b", "c"), share: (40, 80, 80)),
    format-nanoplot(
      "share",
      plot: nanoplot-value-bar(axis: true, label: value => context [#metadata(
          text.size,
        )<bar-label>#str(value)]),
      width: 6em,
    ),
    table-style(style(text: (size: 16pt)), locations: cells-body(
      columns: "share",
      rows: 2,
    )),
    table-options(table-font-size: 9pt),
  )
]

#context {
  let bars = query(<bar>).map(entry => entry.value)
  assert.eq(bars.len(), 3)
  assert.eq(bars.at(1), bars.at(2), message: "bar widths: " + repr(bars))
  let sizes = query(<bar-label>).map(entry => entry.value)
  assert(
    sizes.len() > 0 and sizes.all(size => size == 9pt),
    message: "label sizes: " + repr(sizes),
  )
}

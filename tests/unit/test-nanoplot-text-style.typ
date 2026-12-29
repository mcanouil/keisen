// A text style keeps only its colour on a plot cell, so a weight or a font does
// not change the room a plot gives its labels, and every row of a column keeps
// one track.

#import "/lib.typ": *

#let styled(row, ..text) = table-style(
  style(text: text.named()),
  locations: cells-body(columns: "share", rows: row),
)

// Every row holds the high of the domain, so each bar is as wide as its track.
#[
  #show rect: it => [#metadata((width: it.width, fill: it.fill))<bar>#it]
  #display-table(
    (name: ("a", "b", "c", "d"), share: (80, 80, 80, 80)),
    format-nanoplot("share", plot: nanoplot-value-bar(), width: 6em),
    styled(1, weight: "bold"),
    styled(2, font: "DejaVu Sans Mono"),
    styled(3, weight: "bold", font: "DejaVu Sans Mono", fill: red, size: 16pt),
  )
]

#context {
  let bars = query(<bar>).map(entry => entry.value)
  assert.eq(bars.len(), 4)
  for bar in bars {
    assert.eq(bar.width, bars.first().width, message: "tracks: " + repr(bars.map(bar => bar.width)))
  }
  assert.eq(bars.at(3).fill, red)
}

// A cell of the same column that draws no plot keeps the whole style, whether a
// formatter or a substitution gave its text.
#let seen(key) = context [#metadata(text.weight)#label(key)]

#display-table(
  (name: ("a", "b", "c"), share: (80, 40, none)),
  format-nanoplot("share", rows: row => row.name == "a", plot: nanoplot-value-bar()),
  format("share", rows: row => row.name == "b", _ => seen("formatted")),
  substitute-missing("share", replacement: seen("substituted")),
  table-style(style(text: (weight: "bold")), locations: cells-body(columns: "share")),
)

#context {
  for key in ("formatted", "substituted") {
    assert.eq(query(label(key)).map(entry => entry.value), ("bold",), message: key)
  }
}

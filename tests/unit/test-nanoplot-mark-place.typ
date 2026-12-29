// A mark on a value bar sits directly after the ink of its plot, which is the end
// of the label, or of the bar with `label: none`. The column keeps its width.

#import "/lib.typ": *

#set page(width: auto, height: auto, margin: 8pt)

#let data = (share: (80, 40, -20))

// Labels that say where they end.
#let label-end(value) = [#value#box[#context [#metadata(here().position().x)<label-end>]]]

#let note = table-footnote(
  [A note.],
  mark: [#box[#context [#metadata(here().position().x)<mark-at>]]\*],
  locations: cells-body(columns: "share"),
)

#let placed(key, plot, ..more) = [
  #show rect: it => context [#metadata(here().position().x + measure(it).width)#label(key + "-bar")#it]
  #display-table(data, format-nanoplot("share", plot: plot, width: 6em), note, ..more)
  #metadata(none)#label(key)
]

#let near(found, wanted) = found.zip(wanted).all(((a, b)) => calc.abs((a - b).pt()) < 0.01)

#placed("automatic", nanoplot-value-bar(label: label-end))
#placed("fixed", nanoplot-value-bar(label: label-end), columns-width((share: 9em)))
#placed("bare", nanoplot-value-bar(label: none))
#[
  #set text(lang: "he")
  #placed("mirrored", nanoplot-value-bar(label: label-end))
  #{
    let edge = nanoplot-value-bar(label: label-end)
    let _ = edge.remove("ink-end")
    placed("mirrored-edge", edge)
  }
]

// The last positions of one kind that the table named `key` placed.
#let at(kind, key, count) = {
  let end = query(label(key)).first().location()
  query(selector(kind).before(end)).slice(-count).map(entry => entry.value)
}

#context {
  for key in ("automatic", "fixed") {
    // The fourth mark is the one in the footer.
    let marks = at(<mark-at>, key, 4).slice(0, 3)
    let labels = at(<label-end>, key, 3)
    assert(near(marks, labels), message: key + ": " + repr((marks, labels)))
  }
  let marks = at(<mark-at>, "bare", 4).slice(0, 3)
  let bars = at(label("bare-bar"), "bare", 3)
  assert(near(marks, bars), message: "bare: " + repr((marks, bars)))
  // Right to left, the mark stays on the far side of the plot.
  let marks = at(<mark-at>, "mirrored", 4).slice(0, 3)
  let edge = at(<mark-at>, "mirrored-edge", 4).slice(0, 3)
  assert(near(marks, edge), message: "mirrored: " + repr((marks, edge)))
}

// The room and the column are those of a renderer that reports no `ink-end`.
#context {
  let shipped = nanoplot-value-bar()
  let edge = shipped
  let _ = edge.remove("ink-end")
  let size(plot) = measure(display-table(data, format-nanoplot("share", plot: plot, width: 6em), note))
  assert.eq(size(shipped), size(edge))
}

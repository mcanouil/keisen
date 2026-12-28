// `header-align: auto` and `footer-align: auto` put the title block and the
// notes at the start edge, in both text directions. A style that sets only the
// vertical part keeps the start edge too. The alignment around the table places
// the table and must not reach into its cells.

#import "../../lib.typ": *

#set page(width: auto, height: auto, margin: 0cm)

#let mark(name) = box(width: 1cm, place(top + left, [#metadata(name) <mark>]))

#for (direction, tag) in ((ltr, "ltr"), (rtl, "rtl")) {
  set text(dir: direction)
  block(width: 12cm, align(center, display-table(
    ((item: mark(tag + "-body")),),
    table-header(title: mark(tag + "-title"), subtitle: mark(tag + "-subtitle")),
    table-footnote(mark(tag + "-footnote")),
    table-source-note(mark(tag + "-note")),
    table-options(header-align: auto, footer-align: auto, table-width: 10cm),
  )))
  block(width: 12cm, align(center, display-table(
    ((item: mark(tag + "-plain")),),
    table-header(title: mark(tag + "-styled")),
    table-style(style(align: horizon), locations: cells-title()),
    table-options(table-width: 10cm, cell-vertical-align: horizon),
  )))
}

#context {
  let x = (:)
  for found in query(<mark>) { x.insert(found.value, found.location().position().x) }
  for tag in ("ltr", "rtl") {
    for part in ("title", "subtitle", "footnote", "note", "plain", "styled") {
      assert.eq(x.at(tag + "-" + part), x.at(tag + "-body"), message: tag + " " + part + " is not at the start edge")
    }
  }
}

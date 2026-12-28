// Indentation is applied to the row name, so an indent column with no rowname
// indents nothing and only leaves the table.
// expect: table-stub: indent needs a rowname
// expect: got "level".
// expect: An indent column indents the row names, so name one with rowname.
#import "../../lib.typ": *
#set page(width: auto, height: auto, margin: 0.5cm)
#display-table(
  (region: ("N", "S"), level: (0, 1), units: (5, 3)),
  table-stub(group: "region", indent: "level"),
)

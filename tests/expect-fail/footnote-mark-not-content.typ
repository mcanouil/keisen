// `mark: false` does not turn the mark off: `none` does.
// expect: table-footnote: mark must be content, a string, a symbol, a number, none or auto
// expect: got false.
// expect: Write [text] or "text".
#import "../../lib.typ": *
#set page(width: auto, height: auto, margin: 0.5cm)
#display-table(
  (name: ("Bolt",), units: (5,)),
  table-footnote([Note.], locations: cells-body(columns: "units", rows: 0), mark: false),
)

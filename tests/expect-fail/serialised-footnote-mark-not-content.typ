// A mark of true is refused by the constructor of the footnote.
// expect: table-footnote: mark must be content, a string, a symbol, a number, none or auto
// expect: got true.
// expect: Write [text] or "text".
#import "../../lib.typ": *

#display-table(spec: (
  kind: "display-table",
  data: ((name: "Bolt", units: 1, price: 2),),
  footnotes: ((note: "Counted.", locations: (columns: "units"), mark: true),),
))

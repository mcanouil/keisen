// A mark style that keisen does not know printed numbers and said nothing.
// expect: display-table: footnote-marks must be one of "numbers", "letters", "symbols"
// expect: got "roman"

#import "../../lib.typ": display-table

#display-table(spec: (
  kind: "display-table",
  data: ((units: 1),),
  footnotes: ((note: "n", locations: (part: "body")),),
  options: ("footnote-marks": "roman"),
))

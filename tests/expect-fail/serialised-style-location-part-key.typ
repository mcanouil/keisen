// A style addresses cells as a footnote does, so the same key is refused. The
// stubhead is one cell, and cells-stubhead takes no argument.
// expect: display-table: style in stubhead takes no columns
// expect: got "units".
// expect: cells-stubhead() takes no arguments.

#import "../../lib.typ": display-table

#display-table(spec: (
  kind: "display-table",
  data: ((units: 1),),
  styles: ((style: (fill: "#ff0000"), part: "stubhead", columns: "units"),),
))

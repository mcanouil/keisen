// The colour of a palette stop with an offset is a hex string too.
// expect: data-colour: palette is not a colour
// expect: got "white".
// expect: Write it as a hex string, for example "#08519c".
#import "../../lib.typ": *

#display-table(spec: (
  kind: "display-table",
  data: ((name: "Bolt", units: 1, price: 2),),
  colours: ((palette: (("white", "0%"), ("#08519c", "100%")), columns: "units"),),
))

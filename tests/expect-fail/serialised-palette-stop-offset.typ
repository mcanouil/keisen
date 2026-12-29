// The offset of a palette stop is a percentage, written as a string.
// expect: data-colour: a palette stop must be a colour, or a colour and a percentage
// expect: got ("#ffffff", 0).
// expect: Write "#08519c" or ("#08519c", "100%"), in square brackets in JSON.
#import "../../lib.typ": *

#display-table(spec: (
  kind: "display-table",
  data: ((name: "Bolt", units: 1, price: 2),),
  colours: ((palette: (("#ffffff", 0), ("#08519c", 1)), columns: "units"),),
))

// JSON writes a switch as true or false, not as a word.
// expect: data-colour: reverse must be true or false
// expect: got "yes"
#import "../../lib.typ": *

#display-table(spec: (
  kind: "display-table",
  data: ((name: "Bolt", units: 1, price: 2),),
  colours: ((palette: ("#ffffff", "#08519c"), columns: "units", reverse: "yes"),),
))

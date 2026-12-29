// JSON writes a switch as true or false, not as a word.
// expect: columns-combine: hide-sources must be true or false
// expect: got "no"
#import "../../lib.typ": *

#display-table(spec: (
  kind: "display-table",
  data: ((name: "Bolt", units: 1, price: 2),),
  combines: ((into: "both", from: ("units", "price"), pattern: "{1} {2}", "hide-sources": "no"),),
))

// A misspelled option is an error also when its value is null.
// expect: display-table: unknown option row-strping
// expect: See the reference for the option names this version reads.
#import "../../lib.typ": *

#display-table(spec: (
  kind: "display-table",
  data: ((name: "Bolt", units: 1, price: 2),),
  options: ("row-strping": none),
))

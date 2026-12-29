// Each entry of a dash list is a length with a unit, or "dot".
// expect: display-table: not a length for stroke dash
// expect: got "2px".
// expect: Write a number and one of pt, mm, cm, in, em, or "dot".
#import "../../lib.typ": *

#display-table(spec: (
  kind: "display-table",
  data: ((name: "Bolt", units: 1, price: 2),),
  styles: ((style: (stroke: (paint: "#08519c", dash: ("4pt", "2px"))), columns: "units"),),
))

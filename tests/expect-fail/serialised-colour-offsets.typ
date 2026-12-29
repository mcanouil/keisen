// A palette stop of a specification is held to the offsets of a Typst call.
// expect: data-colour: the palette offsets must run from 0% to 100% in order
// expect: got (0%, 50%).
// expect: Write (white, red), or give every stop an offset from 0% to 100%: ((white, 0%), (red, 30%), (blue, 100%)).
#import "../../lib.typ": *
#set page(width: auto, height: auto, margin: 0.5cm)
#display-table(spec: (
  kind: "display-table",
  data: (units: (1, 2)),
  colours: ((palette: (("#ffffff", "0%"), ("#08519c", "50%")), columns: "units"),),
))

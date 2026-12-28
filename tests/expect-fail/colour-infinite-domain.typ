// An infinite edge gives the palette no span to stretch over.
// expect: data-colour: domain must be auto or a low and a high
// expect: got (0, float.inf).
// expect: Write domain: (0, 100), or leave it auto to span the data.
#import "../../lib.typ": *
#set page(width: auto, height: auto, margin: 0.5cm)
#display-table(
  (x: (1.0, 2.0)),
  data-colour((rgb("#ffffff"), rgb("#000000")), domain: (0, float.inf)),
)

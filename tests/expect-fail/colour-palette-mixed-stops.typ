// A palette holds colours or stops, not both.
// expect: data-colour: the palette mixes colours and stops with an offset
// expect: got (luma(100%), (rgb("#ff4136"), 100%)).
// expect: Write (white, red), or give every stop an offset from 0% to 100%: ((white, 0%), (red, 30%), (blue, 100%)).
#import "../../lib.typ": *
#set page(width: auto, height: auto, margin: 0.5cm)
#display-table(
  (x: (1.0, 2.0)),
  data-colour((white, (red, 100%))),
)

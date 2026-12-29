// A stop is a colour and the ratio where it sits.
// expect: data-colour: a palette stop must be a colour and its offset
// expect: got (rgb("#ff4136"), "100%").
// expect: Write (white, red), or give every stop an offset from 0% to 100%: ((white, 0%), (red, 30%), (blue, 100%)).
#import "../../lib.typ": *
#set page(width: auto, height: auto, margin: 0.5cm)
#display-table(
  (x: (1.0, 2.0)),
  data-colour(((white, 0%), (red, "100%"))),
)

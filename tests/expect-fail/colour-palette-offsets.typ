// The offsets cover the whole scale, in order.
// expect: data-colour: the palette offsets must run from 0% to 100% in order
// expect: got (0%, 60%, 40%, 100%).
// expect: Write (white, red), or give every stop an offset from 0% to 100%: ((white, 0%), (red, 30%), (blue, 100%)).
#import "../../lib.typ": *
#set page(width: auto, height: auto, margin: 0.5cm)
#display-table(
  (x: (1.0, 2.0)),
  data-colour(((white, 0%), (red, 60%), (blue, 40%), (black, 100%))),
)

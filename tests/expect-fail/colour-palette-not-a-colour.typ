// A palette stop written as a colour name is not a hex string.
// expect: data-colour: palette is not a colour
// expect: got "grey".
// expect: Write it as a hex string, for example "#08519c".
#import "../../lib.typ": *
#set page(width: auto, height: auto, margin: 0.5cm)
#display-table(
  (x: (1.0, 2.0)),
  data-colour(("grey",)),
)

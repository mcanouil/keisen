// The missing colour is read as a palette stop is, so a colour name fails in
// the grammar of the package.
// expect: data-colour: missing is not a colour
// expect: got "grey".
// expect: Write it as a hex string, for example "#08519c".
#import "../../lib.typ": *
#set page(width: auto, height: auto, margin: 0.5cm)
#display-table(
  (x: (1.0, 2.0)),
  data-colour((rgb("#ffffff"), rgb("#000000")), missing: "grey"),
)

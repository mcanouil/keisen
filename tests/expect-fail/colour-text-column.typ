// A column named for colouring that holds text and no number would stay plain,
// with nothing to say why.
// expect: data-colour: column name holds no number to colour
// expect: Name a column of numbers, or give a missing colour for the cells the scale cannot place.
#import "../../lib.typ": *
#set page(width: auto, height: auto, margin: 0.5cm)
#display-table(
  (name: ("a", "b")),
  data-colour((red, blue), columns: "name"),
)

// A weight written in place of the text settings.
// expect: style: text must be a dictionary of text settings
// expect: got "bold".
// expect: Write text: (weight: "bold").
#import "../../lib.typ": *
#set page(width: auto, height: auto, margin: 0.5cm)
#display-table(
  (name: ("Bolt",), units: (5,)),
  table-style(
    style(text: "bold"),
    locations: cells-body(),
  ),
)

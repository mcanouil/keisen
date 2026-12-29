// The cell already gives text its content, so no string can stand beside it.
// expect: style: text takes a paint and a size by position, once each
// expect: got ("Libertinus Serif",).
// expect: Name the setting, such as text: (font: "Libertinus Serif").
#import "../../lib.typ": *
#set page(width: auto, height: auto, margin: 0.5cm)
#display-table(
  (name: ("Bolt",), units: (5,)),
  table-style(
    style(text: ("Libertinus Serif",)),
    locations: cells-body(),
  ),
)

// A source note that is an array. Each note takes its own call.
// expect: table-source-note: note must be content, a string, a symbol, a number or none
// expect: got ("One.", "Two.").
// expect: Write [text] or "text".
#import "../../lib.typ": *
#set page(width: auto, height: auto, margin: 0.5cm)
#display-table(
  (name: ("Bolt",), units: (5,)),
  table-source-note(("One.", "Two.")),
)

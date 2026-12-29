// A footnote with its mark and text in a dictionary.
// expect: table-footnote: note must be content, a string, a symbol, a number or none
// expect: got (mark: "a", text: "Note.").
// expect: Write [text] or "text".
#import "../../lib.typ": *
#set page(width: auto, height: auto, margin: 0.5cm)
#display-table(
  (name: ("Bolt",), units: (5,)),
  table-footnote((mark: "a", text: "Note.")),
)

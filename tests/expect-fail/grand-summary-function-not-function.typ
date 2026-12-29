// A wrong entry is refused even where no column calls it.
// expect: grand-summary-rows: functions entry "Note" must be a function
// expect: got none.
// expect: Write (Total: aggregate-sum).
#import "../../lib.typ": *
#set page(width: auto, height: auto, margin: 0.5cm)
#display-table(
  (units: (5, 3)),
  grand-summary-rows(functions: (Note: none), columns: ()),
)

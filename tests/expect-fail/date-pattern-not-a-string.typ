// A pattern is read only when a date is shown, so it is checked where it is written.
// expect: format-date: pattern must be a string, a symbol or auto
// expect: got 5.
// expect: Write "[day]/[month]/[year]".

#import "../../lib.typ": *

#set page(width: auto, height: auto, margin: 0.5cm)

#display-table(
  (d: ("2026-08-26",)),
  format-date("d", pattern: 5),
)

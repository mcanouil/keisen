// Every type that a formatter function or a date pattern can be.

#import "../../lib.typ": *

#set page(width: auto, height: auto, margin: 0.5cm)

#display-table(
  (text: ("a",), number: (1,), content: ([x],), date: ("2026-08-26",), other: ("2026-08-26",)),
  format("text", upper),
  format("number", str),
  format("content", sym.hat),
  format-cell("text", row => [#row.number]),
  format-cell("number", type),
  format-date("date", pattern: "[year]"),
  format-date("other", pattern: symbol("x")),
  format-date("other", pattern: auto),
)

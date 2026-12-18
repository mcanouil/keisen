// The worked example of skills/keisen/SKILL.md, compiled so the skill cannot
// drift from the API it documents.

#import "../../lib.typ": *

#let rows = (
  (field: "Biology", n: 120, share: 0.34, note: "Largest"),
  (field: "Chemistry", n: 80, share: 0.23, note: none),
  (field: "Physics", n: 150, share: 0.43, note: "Growing"),
)

#display-table(
  rows,
  table-header(title: [Majors by field], subtitle: [Counts and shares]),
  table-stub(rowname: "field", label: [Field]),
  columns-label(n: [Majors], share: [Share]),
  columns-align(center, columns: "n"),
  columns-width((field: 4cm, n: 2cm, share: 2cm)),
  format-number("n", decimals: 0),
  format-percent("share", decimals: 0),
  substitute-missing("note", replacement: [None]),
  grand-summary-rows(functions: ("Total": col => col.sum()), columns: "n", format: v => v),
  table-source-note([Source: example data.]),
  theme: theme-minimal(),
)

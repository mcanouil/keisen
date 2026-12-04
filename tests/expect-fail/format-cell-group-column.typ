// A group label has no row behind it, so format-cell on a column that only groups the
// rows can never apply. It did nothing and said nothing.
// expect: format-cell: the group column section has no rows to format
// expect: got "section".
// expect: A group label takes a format with rows: auto that names the column, such as format("section", upper).

#import "../../lib.typ": *

#display-table(
  (section: ("Revenue", "Costs"), line: ("Sales", "Staff"), amount: ((1, 2), (3, 4))),
  table-stub(rowname: "line", group: "section"),
  format-cell("section", row => row.section),
)

// A group label has no row behind it, so substitute-zero with a rows selector on
// a column that only groups the rows can never apply.
// expect: substitute-zero: the group column section has no rows to substitute
// expect: got "section".
// expect: A group label takes a substitution with rows: auto that names the column, such as substitute-zero("section").

#import "../../lib.typ": *

#display-table(
  (section: ("Revenue", "Costs"), line: ("Sales", "Staff"), amount: (1, 0)),
  table-stub(rowname: "line", group: "section"),
  substitute-zero("section", rows: 0),
)

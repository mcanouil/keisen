// Without this check, a misspelled `columns` puts the mark on every column.
// expect: table-footnote: a location has an unknown key colums
// expect: Known keys: part, columns, rows, groups, spanners, notes, parts.

#import "../../src/spec.typ": build-spec
#import "../../src/spec/serialised.typ": resolve-serialised

#resolve-serialised(
  (
    kind: "display-table",
    data: ((units: 1),),
    footnotes: ((note: "n", locations: ((part: "body", colums: "units"),)),),
  ),
  build-spec,
)

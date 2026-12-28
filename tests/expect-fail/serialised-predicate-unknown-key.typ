// A comparison reads `column`, `op` and `value` only.
// expect: predicate: unknown key valu
// expect: Known keys: column, op, value.

#import "../../src/spec.typ": build-spec
#import "../../src/spec/serialised.typ": resolve-serialised

#resolve-serialised(
  (
    kind: "display-table",
    data: ((units: 1),),
    styles: ((style: (fill: "#ff0000"), rows: (column: "units", op: ">", value: 0, valu: 1)),),
  ),
  build-spec,
)

// A composed predicate holds one operator.
// expect: predicate: unknown key or
// expect: Known keys: and.

#import "../../src/spec.typ": build-spec
#import "../../src/spec/serialised.typ": resolve-serialised

#resolve-serialised(
  (
    kind: "display-table",
    data: ((units: 1),),
    styles: (
      (
        style: (fill: "#ff0000"),
        rows: ("and": ((column: "units", op: ">", value: 0),), "or": ((column: "units", op: "<", value: 0),)),
      ),
    ),
  ),
  build-spec,
)

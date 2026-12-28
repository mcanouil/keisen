// A serialised spanner reaches the same check as table-spanner.
// expect: table-spanner: columns must be a name or an array of names
// expect: got 3.
// expect: Write "price" or ("units", "price").

#import "../../src/spec.typ": build-spec
#import "../../src/spec/serialised.typ": resolve-serialised

#resolve-serialised(
  (kind: "display-table", data: ((units: 1),), spanners: ((label: "Metrics", columns: 3),)),
  build-spec,
)

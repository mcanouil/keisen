// The serialised form reaches the same refusal as a written table-stub call.
// expect: table-stub: indent needs a rowname
// expect: got "level".
// expect: An indent column indents the row names, so name one with rowname.

#import "../../src/spec.typ": build-spec
#import "../../src/spec/serialised.typ": resolve-serialised

#resolve-serialised(
  (
    kind: "display-table",
    data: ((level: 0, units: 1),),
    stub: (indent: "level"),
  ),
  build-spec,
)

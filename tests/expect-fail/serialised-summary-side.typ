// A side written as a string is refused by the reader, with the names it takes.
// expect: grand-summary-rows: side must be one of "top", "bottom"
// expect: got "left"
#import "../../src/spec.typ": build-spec
#import "../../src/spec/serialised.typ": resolve-serialised

#resolve-serialised(
  (
    kind: "display-table",
    data: ((units: 1),),
    "grand-summaries": ((name: "aggregate-sum", side: "left"),),
  ),
  build-spec,
)

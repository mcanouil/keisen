// An unknown style property has no effect on the cell.
// expect: display-table: the style dictionary has an unknown key fil
// expect: Known keys: text, fill, stroke, align, inset.

#import "../../src/spec.typ": build-spec
#import "../../src/spec/serialised.typ": resolve-serialised

#resolve-serialised(
  (
    kind: "display-table",
    data: ((units: 1),),
    styles: ((style: (fil: "#ff0000"), part: "body"),),
  ),
  build-spec,
)

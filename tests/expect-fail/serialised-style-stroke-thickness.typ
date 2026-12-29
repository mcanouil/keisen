// A stroke written as a string is a colour when it is spelled as one and a
// thickness otherwise, so a thickness with no unit the package reads is
// reported as a thickness.
// expect: display-table: not a thickness
// expect: got "2px".
// expect: Write a number and one of pt, mm, cm, in, em, or a colour such as "#08519c".

#import "../../src/spec.typ": build-spec
#import "../../src/spec/serialised.typ": resolve-serialised

#resolve-serialised(
  (
    kind: "display-table",
    data: ((units: 1),),
    styles: ((style: (stroke: "2px"), part: "body", columns: "units"),),
  ),
  build-spec,
)

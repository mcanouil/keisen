// The `options` of a serialised specification take the same names as
// `table-options`, so `table-align` is refused there too.
// expect: display-table: unknown option table-align
// expect: See the reference for the option names this version reads.

#import "../../src/spec.typ": build-spec
#import "../../src/spec/serialised.typ": resolve-serialised

#resolve-serialised(
  (kind: "display-table", data: ((units: 1),), options: ("table-align": "end")),
  build-spec,
)

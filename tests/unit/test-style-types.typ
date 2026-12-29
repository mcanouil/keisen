// The style properties are checked for their type only, so every type that a
// cell takes must still build and render.

#import "../../lib.typ" as keisen
#import "../../lib.typ": cells-body, cells-column-labels, display-table, style, table-style

#set page(width: auto, height: auto, margin: 0.5cm)

#let paint = tiling(size: (2pt, 2pt))[.]
#let fade = gradient.linear(red, blue)

#let accepted = (
  fill: (red, fade, paint, none, auto),
  stroke: (1pt, red, fade, paint, 1pt + red, (top: red), (paint: red), none),
  inset: (4pt, 10%, 10% + 1pt, (x: 4pt), auto),
  align: (left, horizon, center + horizon, auto),
  text: ((:), (size: 8pt)),
)

#for (name, values) in accepted {
  for value in values {
    let properties = ((name): value)
    display-table(
      (units: (5,)),
      table-style(style(..properties), locations: (cells-body(), cells-column-labels())),
    )
    // A dictionary written by hand takes the same types.
    display-table((units: (5,)), table-style(properties, locations: cells-body()))
  }
}

// `text` is spread into a call of `text`, so a body cell also takes the other
// values that spread into it.
#for value in (none, arguments(size: 8pt), (red,), ()) {
  display-table((units: (5,)), table-style((text: value), locations: cells-body()))
}

// A serialised style resolves to types that pass the same checks.
#let serialised = keisen._resolve-serialised(
  (
    kind: "display-table",
    data: (a: (1,)),
    styles: (
      (
        style: (
          fill: "#08519c",
          stroke: (bottom: "1pt"),
          inset: (x: "4pt"),
          align: "center + horizon",
          text: (size: "8pt"),
        ),
        part: "body",
      ),
    ),
  ),
  (data, directives, theme) => directives,
).first().style
#assert.eq(table-style(serialised).style, serialised)

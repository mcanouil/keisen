// A palette of stops with offsets is one gradient over all of them. A palette
// of plain colours keeps the colours that a mix of each pair of neighbours gave.

#import "../../src/data.typ": normalise
#import "../../src/parts/colour.typ": colour-styles, data-colour
#import "../../src/spec.typ": build-spec
#import "../../src/spec/serialised.typ": resolve-serialised

// The colours that `data-colour` gives to the fractions of a domain of 0 to 1.
#let sampled(palette, fractions) = colour-styles(
  data-colour(palette, columns: "x", domain: (0, 1)),
  normalise((x: fractions)),
  "x",
).values().map(style => style.fill)

// The mix of one pair of neighbours at a time, kept as the reference.
#let pairwise(palette, fraction) = {
  let steps = palette.len() - 1
  let scaled = fraction * steps
  let lower = calc.min(steps - 1, int(calc.floor(scaled)))
  let within = scaled - lower
  gradient.linear(palette.at(lower), palette.at(lower + 1)).sample(within * 100%)
}

// --- plain colours give the colours they gave before ---

#let fractions = (
  range(0, 1001).map(index => index / 1000)
    + range(0, 100).map(index => index / 99)
    + (1 / 3, 2 / 3, 1 / 7, 0.4999999, 0.5000001)
)

#for palette in (
  (white, red),
  (rgb("#08519c"), rgb("#f7f7f7")),
  (white, red, blue),
  (rgb("#b2182b"), white, rgb("#2166ac")),
  (red, yellow, green, blue),
  (luma(20), rgb("#08519c"), cmyk(0%, 50%, 100%, 0%), oklch(70%, 0.1, 120deg)),
  (color.hsl(10deg, 80%, 50%), color.linear-rgb(10%, 20%, 90%), rgb(0, 0, 0, 40)),
  color.map.viridis,
) {
  assert.eq(sampled(palette, fractions), fractions.map(fraction => pairwise(palette, fraction)))
}

// --- a stop sits at its offset ---

#let uneven = ((white, 0%), (red, 20%), (blue, 100%))
#assert.eq(
  sampled(uneven, (0.0, 0.1, 0.2, 0.6, 1.0)),
  (
    pairwise((white, red), 0.0),
    pairwise((white, red), 0.5),
    pairwise((white, red), 1.0),
    pairwise((red, blue), 0.5),
    pairwise((red, blue), 1.0),
  ),
)

// A hex string is a colour inside a stop too.
#assert.eq(
  sampled((("#ffffff", 0%), ("ff4136", 20%), (blue, 100%)), (0.1, 0.6)),
  sampled(((rgb("#ffffff"), 0%), (rgb("#ff4136"), 20%), (blue, 100%)), (0.1, 0.6)),
)

// Equal neighbouring offsets give a hard step.
#assert.eq(
  sampled(((white, 0%), (red, 50%), (blue, 50%), (black, 100%)), (0.25, 0.75)),
  (pairwise((white, red), 0.5), pairwise((blue, black), 0.5)),
)

// A specification writes a stop as a pair of strings, with any number of stops.
#let written = resolve-serialised(
  (
    kind: "display-table",
    data: (x: (1, 2)),
    colours: ((palette: (("#ffffff", "0%"), ("#ff4136", "20%"), ("#0074d9", "100%")), columns: "x"),),
  ),
  build-spec,
)
#assert.eq(
  written.colours.first().palette,
  ((rgb("#ffffff"), 0%), (rgb("#ff4136"), 20%), (rgb("#0074d9"), 100%)),
)

// --- the stops of a Typst gradient are a palette ---

#for stops in (
  gradient.linear(white, red, blue).stops(),
  gradient.linear(..color.map.viridis).stops(),
) {
  assert.eq(sampled(stops, (0.0, 0.3, 1.0)).len(), 3)
}

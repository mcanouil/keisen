// Every type that a column or part scalar takes still compiles.
#import "../../lib.typ": *

#set page(width: auto, height: auto, margin: 0.5cm)

#let data = (units: (1, 2), price: (1.5, 2.5))

#for width in (auto, 2cm, 2em, 50%, 50% + 1cm, 1fr) {
  display-table(data, columns-width((units: width)))
}

#for given in (auto, left, center, right, start, end, top, horizon, bottom, left + top) {
  display-table(data, columns-align(given))
}

#for hide in (true, false) {
  display-table(
    data,
    columns-combine("range", ("units", "price"), (low, high) => [#low to #high], hide-sources: hide),
  )
}

#for reverse in (true, false) {
  display-table(data, data-colour((red, blue), reverse: reverse))
}

#for level in (1, 2, 7) {
  display-table(data, table-spanner([Figures], ("units", "price"), level: level))
}

#assert.eq(columns-width((units: 2cm)).widths, (units: 2cm))
#assert.eq(columns-align(auto).alignment, auto)
#assert.eq(table-spanner([S], "units", level: 3).level, 3)

// A gap, so that `missing` is read.
#let gaps = (units: (1, none, 3))

#for target in ("fill", "text") {
  for palette in (
    red,
    "#08519c",
    "08519c",
    luma(100),
    (white,),
    (white, red),
    ("#ffffff", red),
    color.map.viridis,
    gradient.linear(white, red).stops(),
  ) {
    display-table(gaps, data-colour(palette, target: target))
  }
  for missing in (none, red, "#08519c") {
    display-table(gaps, data-colour((white, red), target: target, missing: missing))
  }
}

// Text takes a paint that no fill can, since a fill chooses its text colour.
#for paint in (gradient.linear(white, red), tiling(size: (2pt, 2pt))[x]) {
  display-table(gaps, data-colour(paint, target: "text", missing: paint))
  display-table(gaps, data-colour((paint,), target: "text"))
}

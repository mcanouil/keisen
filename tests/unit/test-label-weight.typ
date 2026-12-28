// A weight or a size in a style wins over the one that keisen gives a label.
// Each table has a label wider than everything else, so the table width shows
// the weight and the size.

#import "/lib.typ": *

#let wide = [MMMMMMMMMMMMMMMMMMMM]
#let data = (id: ("a",), region: ("r",), x: (1,))

#let regular = style(text: (weight: "regular"))
#let bold = style(text: (weight: "bold"))
#let filled = style(fill: aqua)

#let build(directives, location, options, styled) = display-table(
  data,
  ..directives,
  ..if styled == none {
    ()
  } else {
    (table-style(styled, locations: location),)
  },
  table-options(..options),
)

#let cases = (
  "title": (
    (table-header(title: wide),),
    cells-title(parts: "title"),
    (:),
  ),
  "column labels": (
    (columns-label(x: wide, id: [], region: []),),
    cells-column-labels(columns: "x"),
    (:),
  ),
  "stubhead": (
    (table-stub(rowname: "id", label: wide), columns-label(region: [], x: [])),
    cells-stubhead(),
    (:),
  ),
  "spanner": (
    (table-spanner(wide, ("x",)), columns-label(id: [], region: [], x: [])),
    cells-column-spanners(),
    (:),
  ),
  "row names": (
    (table-stub(rowname: "id"), columns-label(id: [])),
    cells-stub(),
    ("stub-weight": "bold"),
  ),
  "group label": (
    (table-stub(group: "region"), format("region", value => wide)),
    cells-row-groups(),
    (:),
  ),
  "summary label beside a stub": (
    (
      table-stub(rowname: "id"),
      grand-summary-rows(
        functions: (MMMMMMMMMMMMMMMMMMMM: aggregate-sum),
        columns: "x",
      ),
    ),
    cells-grand-summary(),
    (:),
  ),
  "summary label in a label column": (
    (
      summary-rows(
        functions: (MMMMMMMMMMMMMMMMMMMM: aggregate-sum),
        columns: "id",
      ),
      table-stub(group: "region"),
    ),
    cells-summary(),
    (:),
  ),
)

#context {
  let wrong = ()
  for (name, (directives, location, options)) in cases {
    let width(styled) = {
      measure(build(
        directives,
        location,
        options,
        styled,
      )).width
    }
    let plain = width(none)
    if width(regular) >= plain { wrong.push(name + ": regular") }
    if width(bold) != plain { wrong.push(name + ": bold by default") }
    if width(filled) != plain { wrong.push(name + ": fill only") }
  }
  assert.eq(wrong, ())
}

// The options that give each part its weight and its size. A subtitle has no
// weight option.
#let settings = (
  "title": ("header-title-weight", "header-title-size"),
  "subtitle": (none, "header-subtitle-size"),
  "column labels": ("column-labels-weight", "column-labels-size"),
  "spanner": ("column-labels-weight", "column-labels-size"),
  "stubhead": ("column-labels-weight", "column-labels-size"),
)
#let subtitle = (
  (table-header(title: [], subtitle: wide),),
  cells-title(parts: "subtitle"),
  (:),
)

#context {
  let wrong = ()
  for (name, (weight, size)) in settings {
    let (directives, location, _) = (cases + (subtitle: subtitle)).at(name)
    let width(options, styled) = {
      measure(build(
        directives,
        location,
        options,
        styled,
      )).width
    }
    let sized(value) = style(text: (size: value))
    let option-of(key, value) = ((key): value)
    let plain = width((:), none)
    if weight != none {
      let light = option-of(weight, "regular")
      if width(light, none) != width((:), regular) {
        wrong.push(name + ": weight option")
      }
      if width(light, bold) != plain {
        wrong.push(name + ": style weight over the option")
      }
    }
    let large = option-of(size, 2em)
    if width(large, none) <= plain { wrong.push(name + ": size option") }
    for value in (16pt, 1.5em) {
      if width(large, sized(value)) != width((:), sized(value)) {
        wrong.push(name + ": style size " + repr(value) + " over the option")
      }
    }
    // An em in a style is relative to the text of the table, as in the option.
    if width(large, sized(1.5em)) != width(option-of(size, 1.5em), none) {
      wrong.push(name + ": style size in em")
    }
  }
  assert.eq(wrong, ())
}

// Markup inside a label keeps its own emphasis over a regular style.
#context {
  let width(label) = {
    measure(build(
      (columns-label(x: label),),
      cells-column-labels(columns: "x"),
      (:),
      regular,
    )).width
  }
  assert(width([*#wide*]) > width(wide))
}

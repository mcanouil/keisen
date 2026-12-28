///! Style builder, style resolution, and merge order.
///!
///! Styles are resolved once into a dictionary keyed by cell address, then read
///! once per cell. Re-testing every directive against every cell would cost
///! directives times cells on a table where both grow.

#import "locations.typ": expand
#import "utils/errors.typ": fail, fail-type

// Only the properties that are set appear, so a merge of a later style over an
// earlier one keeps the other properties.
#let style(text: none, fill: none, stroke: none, align: none, inset: none) = {
  let out = (:)
  if text != none { out.insert("text", text) }
  if fill != none { out.insert("fill", fill) }
  if stroke != none { out.insert("stroke", stroke) }
  if align != none { out.insert("align", align) }
  if inset != none { out.insert("inset", inset) }
  out
}

// The serialised spec accepts the arguments of `style()` and no other property.
#let STYLE-PROPERTIES = ("text", "fill", "stroke", "align", "inset")

#let table-style(properties, locations: none) = {
  if type(properties) != dictionary {
    fail-type(
      "table-style",
      "style",
      properties,
      "a dictionary built with style()",
      hint: "Write table-style(style(fill: aqua)).",
    )
  }
  (
    kind: "style",
    style: properties,
    locations: locations,
  )
}

// The keys that Typst accepts in a dictionary of sides, each with the narrow
// keys that it covers. A stroke dictionary with `paint` or `thickness` is one
// value, and Typst refuses a mix of the two kinds.
#let _covered-sides = (
  left: (),
  right: (),
  top: (),
  bottom: (),
  x: ("left", "right"),
  y: ("top", "bottom"),
  rest: ("left", "right", "top", "bottom", "x", "y"),
)

// The serialised spec accepts the same sides for an inset.
#let INSET-SIDES = _covered-sides.keys()

#let _is-sides(value) = {
  type(value) == dictionary and value.keys().all(key => key in _covered-sides)
}

// Typst gives a narrow side priority over a broad one. Thus a later broad key
// must remove the earlier keys that it covers, or they stay in effect.
#let _merge-sides(earlier, later) = {
  if not _is-sides(later) { return later }
  let out = if _is-sides(earlier) { earlier } else { (rest: earlier) }
  for key in later.keys() {
    for covered in _covered-sides.at(key) {
      _ = out.remove(covered, default: none)
    }
  }
  out + later
}

// The one merge of two styles, for `table-style` and for `data-colour`.
#let merge-styles(earlier, later) = {
  let out = earlier + later
  if "text" in earlier and "text" in later {
    out.insert("text", earlier.text + later.text)
  }
  for name in ("stroke", "inset") {
    if name in earlier and name in later {
      out.insert(name, _merge-sides(earlier.at(name), later.at(name)))
    }
  }
  out
}

// One key per addressable cell. `repr` of the row keeps `none` and an integer
// apart without a second dictionary level.
#let _key(part, row, column) = part + "|" + repr(row) + "|" + repr(column)

#let build-index(spec) = {
  let index = (:)
  for directive in spec.styles {
    // A style with nowhere to go is a mistake worth naming: silently styling
    // nothing would look like the style itself failing.
    if directive.locations == none {
      fail(
        "table-style",
        "no locations given",
        hint: "Name cells with cells-body(), cells-column-labels(), and the rest.",
      )
    }
    for address in expand(directive.locations, spec) {
      let key = _key(address.part, address.row, address.column)
      // Later directives win, which makes "style the column, then override one
      // row" read in the order it is written.
      index.insert(key, merge-styles(index.at(key, default: (:)), directive.style))
    }
  }
  index
}

#let style-for(index, part, row, column) = {
  index.at(_key(part, row, column), default: (:))
}

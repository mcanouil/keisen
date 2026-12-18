// The facade exports the public grammar and nothing else. Typst has no privacy:
// a wildcard import re-exports every module-level binding, so a helper the
// facade needs for itself is aliased with a leading underscore, which is the
// convention ARCHITECTURE.md sets for everything internal.

#import "../../lib.typ" as keisen

#let exported = dictionary(keisen).keys().sorted()

#let public = (
  "aggregate-count", "aggregate-max", "aggregate-mean", "aggregate-median", "aggregate-min",
  "aggregate-quantile", "aggregate-standard-deviation", "aggregate-sum",
  "cells-body", "cells-column-labels", "cells-column-spanners", "cells-footnotes",
  "cells-grand-summary", "cells-row-groups", "cells-source-notes", "cells-stub", "cells-stubhead",
  "cells-summary", "cells-title",
  "columns-align", "columns-combine", "columns-hide", "columns-label", "columns-move", "columns-width",
  "data-colour", "display-table",
  "format", "format-bytes", "format-cell", "format-currency", "format-date", "format-integer",
  "format-markup",
  "format-nanoplot", "format-number",
  "format-percent", "format-scientific",
  "grand-summary-rows", "nanoplot-bar", "nanoplot-line", "nanoplot-points",
  "nanoplot-value-bar",
  "style", "substitute-missing", "substitute-zero", "summary-rows",
  "table-footnote", "table-header", "table-options", "table-row-group", "table-source-note",
  "table-spanner", "table-stub", "table-style",
  "theme-booktabs", "theme-compact", "theme-default", "theme-minimal",
)

#for name in public {
  assert(name in exported, message: "missing from lib.typ: " + name)
}

// The skill names every public symbol, so a symbol added to the grammar
// without a line in skills/keisen/SKILL.md fails here.
#let skill = read("/skills/keisen/SKILL.md")

#for name in public {
  assert(
    skill.contains("`" + name + "`"),
    message: "missing from skills/keisen/SKILL.md: " + name,
  )
}

// The internal aliases are listed rather than exempted by their prefix: an
// exemption for every underscore name would let a genuine leak through as long
// as it happened to be named like an alias.
#let internal = ("_assemble", "_build-spec", "_check", "_resolve-serialised")

#for name in exported {
  assert(
    name in public or name in internal,
    message: "internal helper leaked from lib.typ: " + name,
  )
}

#for name in internal {
  assert(name in exported, message: "internal alias no longer bound: " + name)
}

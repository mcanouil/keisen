# Keisen

Create elegant **display tables** from tabular data.

_Keisen_ (罫線) is Japanese for the ruled lines of a table.
The library implements the **display-table grammar** in a declarative API for Typst documents, inspired by [`gt`](https://gt.rstudio.com) (R) and [`great_tables`](https://posit-dev.github.io/great-tables/) (Python).

Documentation: <https://m.canouil.dev/keisen>.

## Quick look

```typst
#import "@preview/keisen:0.3.0": *

#let sales = (
  product: ("Bolt", "Nut", "Beam", "Plate"),
  region: ("North", "North", "South", "South"),
  units: (1250, 860, 430, none),
  revenue: (18750, 12900, 21500, 31500),
  margin: (0.124, 0.038, 0.091, 0.157),
)

#display-table(
  sales,
  table-header(
    title: [Regional sales],
    subtitle: [Financial year 2025 to 2026],
  ),
  table-stub(rowname: "product", group: "region", label: [Product]),
  columns-label(
    units: [Units],
    revenue: [Revenue],
    margin: [Margin],
  ),
  table-spanner([Performance], ("revenue", "margin")),
  format-integer("units"),
  format-currency("revenue", currency: "EUR", decimals: 0),
  format-percent("margin", decimals: 1),
  substitute-missing(auto, replacement: [--]),
  summary-rows(
    functions: (Subtotal: aggregate-sum),
    columns: ("units", "revenue"),
  ),
  grand-summary-rows(
    functions: (Total: aggregate-sum),
    columns: ("units", "revenue"),
  ),
  table-style(
    style(text: (fill: rgb("#c8442f"), weight: "bold")),
    locations: cells-body(columns: "margin", rows: row => row.margin < 0.05),
  ),
  data-colour(
    ("#fbfbf8", "#2c5f82"),
    columns: "revenue",
  ),
  table-footnote(
    [Excludes intra-group sales.],
    locations: cells-column-labels(columns: "revenue"),
  ),
  table-source-note([Source: internal ledger, extracted 2026-04-01.]),
  theme: theme-booktabs(),
)
```

Every part of a display table is addressed by name: the header, the stub with its row groups, the column labels and their spanners, the body, the summary rows, the source notes, and the footnotes whose marks are numbered in reading order.
Cells are styled by what the data says, not by where they sit, and numbers are formatted in Typst's `decimal` type rather than in floats.
A row group spanning a page break reprints its label, because groups are rendered as native repeating subheaders.

## AI assistants

The documentation ships a machine-readable copy for large language models at <https://m.canouil.dev/keisen/llms.txt>.
Every page also has a `.llms.md` companion.

An installable skill teaches coding agents to author _Keisen_ tables against that reference.
Install it with the agent-neutral [`skills`](https://github.com/vercel-labs/skills) CLI:

```bash
npx skills add mcanouil/keisen
```

The repository also doubles as a plugin marketplace:

```text
/plugin marketplace add mcanouil/keisen
/plugin install keisen@keisen
```

## Dependencies

_Keisen_ imports no third-party Typst package, so installing it fetches _Keisen_ and nothing else.
See [`typst.toml`](typst.toml) for the authoritative Typst compiler version.

Formatting is a protocol rather than a dependency, so packages such as [`zero`](https://typst.app/universe/package/zero/) plug in without _Keisen_ importing them.
Nanoplots are drawn with native Typst primitives for the same reason, and `format-nanoplot` takes any renderer, so one written in a document works as well as the four that ship.

## Contributing

> [!NOTE]
> Keisen is an unfunded spare-time project, and the API is still settling.
> Bug reports are welcome on the issue tracker, and ideas and questions in Discussions.
>
> I do not accept pull requests for now.
> The internals shift between releases.
> Every review costs time that I must take from the work that moves the library forward.
> I am also especially careful in the current climate of unreviewed LLM-authored patches.
> Once the surface is stable I will accept pull requests, and I will say so here.
>
> Thanks in advance for your patience and your understanding.

See [`CONTRIBUTING.md`](CONTRIBUTING.md) for where to file what, and for how the source is built and tested.
Terms used across the source tree (`spec`, `slots`, `row plan`, `location`, `_index`, …) are catalogued in [`GLOSSARY.md`](GLOSSARY.md).
How the pipeline fits together is described in [`ARCHITECTURE.md`](ARCHITECTURE.md).

## Citation

If you use _Keisen_ in your work, cite it.
Citation metadata is provided in [`CITATION.cff`](CITATION.cff).
GitHub renders it via the "Cite this repository" widget on the repository sidebar.

## License

This project is licensed under the MIT License.
See the [LICENSE](LICENSE) file for details.

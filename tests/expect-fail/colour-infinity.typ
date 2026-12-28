// An automatic domain spans the data, and a span that ends at infinity places
// no value. `columns: auto` reaches the column too.
// expect: data-colour: column x holds an infinite value in row 1
// expect: Give a domain, such as domain: (0, 100), which clamps an infinite value.
#import "../../lib.typ": *
#set page(width: auto, height: auto, margin: 0.5cm)
#display-table(
  (x: (1.0, float.inf)),
  data-colour((rgb("#ffffff"), rgb("#000000"))),
)

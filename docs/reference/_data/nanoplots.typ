#import "/lib.typ": *

#let shops = (
  (shop: "Leeds", visits: (12, 15, 14, 18, 21, 24), profit: (4, 2, -3, -5, 1, 3)),
  (shop: "York", visits: (22, 20, 17, 16, 12, 9), profit: (-2, -1, 1, 3, 4, 6)),
  (shop: "Hull", visits: (15, 15, 16, 15, 17, 16), profit: (5, 6, 5, 7, 6, 7)),
  (shop: "Bath", visits: (8, 10, 13, 12, 14, 13), profit: (1, -1, 1, -1, 1, -1)),
)

#let stock = (
  (item: "Lamp", units: 41),
  (item: "Desk", units: 17),
  (item: "Chair", units: 88),
  (item: "Shelf", units: -6),
)

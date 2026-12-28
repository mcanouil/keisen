#import "/lib.typ": *

#let sales = (
  (region: "North", city: "Lille", units: 1240, price: 18.5),
  (region: "North", city: "Amiens", units: 860, price: 21.0),
  (region: "South", city: "Nice", units: 2310, price: 16.75),
  (region: "South", city: "Toulon", units: 975, price: 19.2),
)

#let readings = (
  (city: "Lille", reading: 4),
  (city: "Amiens", reading: 8),
  (city: "Nice", reading: none),
  (city: "Toulon", reading: 6),
  (city: "Arles", reading: 10),
)

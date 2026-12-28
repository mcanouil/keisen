#import "/lib.typ": *

#let sales = (
  (region: "North", city: "Lille", units: 1240, price: 18.5),
  (region: "North", city: "Amiens", units: 860, price: 21.0),
  (region: "South", city: "Nice", units: 2310, price: 16.75),
  (region: "South", city: "Toulon", units: 975, price: 19.2),
)

#let estimates = (
  (term: "Intercept", estimate: 1.42, error: 0.18),
  (term: "Age", estimate: 0.37, error: 0.05),
  (term: "Dose", estimate: -2.05, error: 0.41),
  (term: "Baseline", estimate: 0.0, error: none),
)

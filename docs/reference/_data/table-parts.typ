#import "/lib.typ": *

#let sales = (
  (region: "North", city: "Lille", units: 1240, price: 18.5),
  (region: "North", city: "Amiens", units: 860, price: 21.0),
  (region: "South", city: "Nice", units: 2310, price: 16.75),
  (region: "South", city: "Toulon", units: 975, price: 19.2),
)

#let accounts = (
  (section: "Income", line: "Sales", level: 0, amount: 5200),
  (section: "Income", line: "Online", level: 1, amount: 1900),
  (section: "Income", line: "Shops", level: 1, amount: 3300),
  (section: "Costs", line: "Wages", level: 0, amount: 2100),
  (section: "Costs", line: "Rent", level: 0, amount: 900),
)

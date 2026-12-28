#import "/lib.typ": *

#let accounts = (
  (item: "Sales", amount: 1234567.5, change: 0.052, share: 62.5, budget: 1200000),
  (item: "Returns", amount: -2500.25, change: -0.15, share: 29.5, budget: none),
  (item: "Fees", amount: 12.0, change: 0.004, share: 8, budget: 250.5),
  (item: "Tax", amount: 980.0, change: 0, share: 0, budget: 0),
)

#let parts = (
  (name: "Sensor", updated: "2026-08-14", note: "*Tested*", size: 512, charge: 1.6e-19),
  (name: "Camera", updated: "2026-03-01T09:30:00", note: "Ships _late_", size: 2048, charge: 0.00000025),
  (name: "Logger", updated: datetime(year: 2026, month: 6, day: 17), note: "Reads `.csv`", size: 1536000, charge: 250000),
  (name: "Archive", updated: "2026-01-05", note: "", size: 1073741824, charge: 9990),
)

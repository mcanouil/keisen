// A boolean or a datetime with no format prints as text, not as Typst code.

#import "../../src/render/layout.typ": slots-to-content

#let day = (year: 2026, month: 1, day: 2)
#let time = (hour: 9, minute: 30, second: 0)

#assert.eq(slots-to-content(true), [#"true"])
#assert.eq(slots-to-content(false), [#"false"])
#assert.eq(slots-to-content(datetime(..day)), [#"2026-01-02"])
#assert.eq(slots-to-content(datetime(..time)), [#"09:30:00"])
#assert.eq(slots-to-content(datetime(..day, ..time)), [#"2026-01-02 09:30:00"])
#assert.eq(slots-to-content(12), [#12])
#assert.eq(slots-to-content(none), [])

#import "/lib.typ": *

// Dictionary links: unknown keys and missing from/to must fail loudly
#assert-panic(() => autoseg(("a", "b"), features: ("x", ""), links: ((from: 0, to: 1, arow: false),)))
#assert-panic(() => autoseg(("a", "b"), features: ("x", ""), links: ((from: 0, arrow: false),)))
#assert-panic(() => autoseg(("a", "b"), features: ("x", ""), links: ((to: 1),)))

// Well-formed dictionaries and tuples mix in one call
#autoseg(("a", "b"), features: ("x", ""), links: ((from: 0, to: 1, dash: "solid"), (0, 0)), arrow: true)

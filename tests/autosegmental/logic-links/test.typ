#import "/lib.typ": *

// Dictionary links: unknown keys and missing from/to must fail loudly
#assert-panic(() => autoseg(("a", "b"), features: ("x", ""), links: ((from: 0, to: 1, arow: false),)))
#assert-panic(() => autoseg(("a", "b"), features: ("x", ""), links: ((from: 0, arrow: false),)))
#assert-panic(() => autoseg(("a", "b"), features: ("x", ""), links: ((to: 1),)))

// Well-formed dictionaries and tuples mix in one call
#autoseg(("a", "b"), features: ("x", ""), links: ((from: 0, to: 1, dash: "solid"), (0, 0)), arrow: true)

// Positions outside the segments used to fail with "Unknown element 'n9'"
// (links) or be ignored silently (delinks, highlight, float, multilinks)
#let s = ("k", "a", "n", "t")
#let f = ("", "", "[+nas]", "")
#assert-panic(() => autoseg(s, features: f, links: ((2, 9),)))
#assert-panic(() => autoseg(s, features: f, links: ((from: 7, to: 1),)))
#assert-panic(() => autoseg(s, features: f, delinks: ((7, 1),)))
#assert-panic(() => autoseg(s, features: f, delinks: ((2, 4),)))
#assert-panic(() => autoseg(s, features: f, highlight: (9,), tone: true))
#assert-panic(() => autoseg(s, features: f, float: (4,)))
#assert-panic(() => autoseg(s, features: f, multilinks: ((2, (0, 5)),)))
// A feature position needs a feature; a branch must exist
#assert-panic(() => autoseg(s, features: f, links: ((0, 1),)))
#assert-panic(() => autoseg(s, features: ("", ("H", "L"), "", ""), links: (((1, 2), 0),)))
// More features than segments used to drop the extra ones
#assert-panic(() => autoseg(("a", "b"), features: ("x", "y", "z")))
#autoseg(s, features: f, links: ((2, 1),), delinks: ((2, 2),), float: (3,))
#autoseg(s, features: ("", ("H", "L"), "", ""), links: (((1, 1), 2),), tone: true, highlight: ((1, 0),))

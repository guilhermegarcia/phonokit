#import "/lib.typ": *

// Positions outside the grid used to fail with "array index out of bounds",
// and ipa, tier-labels and arrow-delinks out of range were ignored
#let lv = (("a", "b"), ("c", "d"))
#assert-panic(() => multi-tier(levels: lv, links: (((0, 0), (9, 9)),)))
#assert-panic(() => multi-tier(levels: lv, links: (((0, 0), (1, 2)),)))
#assert-panic(() => multi-tier(levels: lv, highlight: ((2, 0),)))
#assert-panic(() => multi-tier(levels: lv, float: ((0, -1),)))
#assert-panic(() => multi-tier(levels: lv, ipa: (2,)))
#assert-panic(() => multi-tier(levels: lv, tier-labels: ((5, "x"),)))
#assert-panic(() => multi-tier(levels: lv, arrows: (((0, 0), (1, 1)),), arrow-delinks: (1,)))
#multi-tier(levels: lv, links: (((0, 0), (1, 1)),), highlight: ((1, 1),), ipa: (1,), tier-labels: ((1, "x"),), arrows: (((0, 1), (1, 0)),), arrow-delinks: (0,))

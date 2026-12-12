#import "/lib.typ": *

// geom-group: a node name that doesn't exist used to be ignored (no arrow, no
// delink, or every node dimmed). Names carry the tree's number.
#let pair = ((ph: "/a/"), (ph: "/n/"))
#assert-panic(() => geom-group(..pair, arrows: ((from: "nasal9", to: "root1"),)))
#assert-panic(() => geom-group(..pair, arrows: (("nasal2", "root3"),)))
#assert-panic(() => geom-group(..pair, delinks: ("nasal1",))) // the nasal node is in tree 2
#assert-panic(() => geom-group(..pair, highlight: ("nasal",))) // missing tree number
#assert-panic(() => geom-group(..pair, position: (("xyz2", 0.1, 0.1),)))
#geom-group(..pair, arrows: ((from: "nasal2", to: "root1"),), highlight: ("nasal2", "root1"), delinks: ("nasal2",))

// geom: names may be bare ("nasal") or carry the 1 ("nasal1") in every argument
#assert-panic(() => geom(ph: "/n/", delinks: ("xyz",)))
#assert-panic(() => geom(ph: "/n/", highlight: ("xyz1",)))
#assert-panic(() => geom(ph: "/n/", position: (("xyz", 0.1, 0.1),)))
#geom(ph: "/n/", highlight: ("nasal",), delinks: ("nasal1",), position: (("nasal", 0.1, 0),))
#geom(ph: "/n/", highlight: "nasal1", delinks: "nasal")

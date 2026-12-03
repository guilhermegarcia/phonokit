#import "/lib.typ": *
#set page(width: auto, height: auto, margin: 0.5em)

// A link from a multilinked tone starts at the tone as drawn (the midpoint of
// its segments), not at its original column. Bug: the dashed line started under "a".
#autoseg(
  ("a", "b", "c"),
  features: ("H", "", ""),
  multilinks: ((0, (0, 1)),),
  links: ((from: 0, to: 2, arrow: true),),
  tone: true,
)

// Same with a delink on the new link, and a features tier
#autoseg(
  ("a", "b", "c", "d"),
  features: ("[+hi]", "", "", ""),
  multilinks: ((0, (0, 2)),),
  links: ((0, 3),),
  delinks: ((0, 3),),
)

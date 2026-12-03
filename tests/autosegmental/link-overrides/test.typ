#import "/lib.typ": *
#set page(width: auto, height: auto, margin: 0.5em)

// Dictionary links override the global arrow/dash per link; tuples use the globals.
// [cor] is delinked: solid, no arrow; the two spreading links stay dashed with arrows.
#autoseg(
  ("@", "n", "#", "k", "E", "g", "I", "n"),
  features: ("[cor]", "[+son]", "", "[αpt]", "", "", "", ""),
  links: (
    (from: 0, to: 1, arrow: false, dash: "solid"),
    (1, 3),
    (3, 1),
  ),
  delinks: ((0, 1),),
  float: (0,),
  arrow: true,
  spacing: 1.5,
)

// Per-link arrow on a sub-indexed branching tone, with a dotted override
#autoseg(
  ("a", "b", "a"),
  features: (("H", "L"), "", ""),
  links: ((from: (0, 1), to: 2, arrow: true, dash: "dotted"),),
  tone: true,
)

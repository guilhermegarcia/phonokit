#import "/lib.typ": *
#set page(width: auto, height: auto, margin: 0.5em)

// The full trees of Clements & Hume (1995), as in the manual. They have enough room:
// what moves the labels of smaller trees apart must leave these alone.
#geom(
  root: ("±son", "±approx", "-vocoid"), spread: true, constricted: true, nasal: true, voice: true, labial: true,
  coronal: true, anterior: true, distributed: true, dorsal: true, continuant: true,
)
#geom(
  root: ("+son", "+approx", "+vocoid"), spread: true, constricted: true, nasal: true, aperture: (true, true, true),
  coronal: true, anterior: "-", distributed: true, dorsal: true, continuant: true, scale: 0.9,
)
#geom(ph: "n") #geom(ph: "\\:n") #geom(ph: "l") #geom(ph: "u", nasal: true)

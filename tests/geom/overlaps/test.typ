#import "/lib.typ": *
#set page(width: auto, height: auto, margin: 0.5em)

// The matrix covered the end of a label wider than "root"
#geom(ph: "a", ui-lang: "fr")
#geom(ph: "a", ui-lang: "fr", scale: 1.5)
#geom-group((ph: "a"), (ph: "n", scale: 0.7), ui-lang: "fr")

// "laryngeal" and "oral cavity" ran into each other when their subtrees were narrow
#geom(ph: "h") #geom(ph: "?")

// In vowels, "oral cavity" was moved onto "laryngeal" and [nasal], and [cont] onto a line
#geom(ph: "i", voice: "+") #geom(ph: "u", voice: "+", nasal: true) #geom(ph: "i", voice: "+", continuant: "+")

// [+nasal] is wider than [nasal]: it touched the lines on both sides
#geom(ph: "n", nasal: "+") #geom(ph: "ts", nasal: "-")

#import "/lib.typ": *
#set page(width: auto, height: auto, margin: 0.5em)
#set text(font: "Charis", size: 9pt)

// A syllable without a stress digit used to fail with "string contains
// invalid digits". It prints an error; a non-ASCII last letter doesn't crash.
#met-grid("bu.tter1")

#met-grid("baʃ")

#met-grid("ʃa2.ma1")

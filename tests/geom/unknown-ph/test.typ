#import "/lib.typ": *
#set page(width: auto, height: auto, margin: 0.5em)
#set text(font: "Charis", size: 9pt)

// An unknown ph used to be ignored, drawing a bare root. Both print an error.
#geom(ph: "/zzz/")

#geom-group((ph: "/a/"), (ph: "/zz/"))

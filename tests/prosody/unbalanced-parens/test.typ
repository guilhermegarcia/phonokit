#import "/lib.typ": *
#set page(width: auto, height: auto, margin: 0.5em)
#set text(font: "Charis", size: 9pt)

// A dangling or nested parenthesis used to be accepted silently
#word("(pa.ra")

#word("pa.ra)")

#word("((pa.ra))")

#word-mora("(pa.ra")

#foot-mora("pa.ra)")

// Balanced feet still draw
#word("(pa.ra)(pa.ra)", scale: 0.6)

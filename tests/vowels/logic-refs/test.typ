#import "/lib.typ": *

// Arrow endpoints and highlights that are not vowels of the chart used to be
// dropped silently. They are errors now.
#assert-panic(() => vowels("aeiou", arrows: (("a", "x"),)))
#assert-panic(() => vowels("aeiou", highlight: ("y",))) // known vowel, not plotted
#assert-panic(() => vowels("english", arrows: (("i:", "u:"),))) // the preset has no length
#assert-panic(() => vowels("english", highlight: ("i:",)))
#assert-panic(() => vowels("i: e", highlight: ("i",))) // "i" doesn't match "iː"
#assert-panic(() => vowels("iː u", highlight: ("i",)))
#assert-panic(() => vowels("i: u", arrows: (("i", "u"),)))
#assert-panic(() => vowels("i u", arrows: (("i:", "u"),)))
#assert-panic(() => vowels("aeiou", arrows: ((("x", 0.5, 0.2), "a"),))) // shifted endpoint
#assert-panic(() => vowels("aeiou", highlight: (("x", 0.5, 0.2),)))

// Valid endpoints and highlights compile
#vowels("aeiou", arrows: (("i", "y"),)) // known vowel, not plotted: usual position
#vowels("aeiou", arrows: ((("i", 0.5, -0.3), "a"),), shift: (("i", 0.5, -0.3),))
#vowels("i i: u", arrows: (("i", "i:"),), highlight: ("i:",))
#vowels("english", arrows: (("a", "U"),), highlight: ("I",))
#vowels("french", nasals: true, highlight: ("a", "o"), arrows: (("a", "o"),))
#vowels("a ã ã: o", nasals: true, highlight: ("ã:",), arrows: (("a", "ã:"),))

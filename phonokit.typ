#import "lib.typ": *
#import "@preview/fontawesome:0.6.2": *
// #phonokit-init(font: "New Computer Modern")
#show: ex-rules

#let myYellow = rgb(247, 140, 70)     // Laval yellow/orange
#let in-pratique = state("in-pratique", false)

#let new(content) = highlight(fill: rgb("#27ae60").lighten(80%))[#content]

#let important(title: "", content) = [
  #in-pratique.update(true)
  #block(
    fill: myYellow.lighten(85%),
    stroke: (left: 3pt + myYellow),
    inset: 1em,
    radius: 0.3em,
    width: 100%,
  )[
    *#title* #content
  ]
  #in-pratique.update(false)
]

// NOTE: Code styling (context-aware for pratique slides)
#show raw.where(block: false): it => context {
  let c = if it.lang == none and it.text.starts-with("#") {
    raw(it.text, lang: "typ")
  } else {
    it
  }
  let size = if it.text.starts-with("#") { 1.15em } else { 1.1em }
  let bg = if in-pratique.get() { myYellow.lighten(70%) } else { rgb("#f0f0f0") }
  box(
    fill: bg,
    inset: (x: 3pt, y: 0pt),
    outset: (y: 4pt),
    radius: 3pt,
    text(
      font: "Berkeley Mono",
      ligatures: true,
      discretionary-ligatures: true,
      historical-ligatures: true,
      size: size,
      fill: blue.darken(10%),
      c,
    ),
  )
}




// Logo:
#let kit = text(font: "Charis", fill: blue.darken(5%))[*#emph[k]it*]
#let logo = text(font: "Charis")[*phono*#kit]

// Section tags:
#let new-dot = text(fill: rgb("#27ae60"), size: 1em)[ ●]
#let recent-dot = text(fill: rgb("#f39c12"), size: 1em)[ ●]

#set math.equation(numbering: "(1)")
// #show raw.where(block: false): it => {
//   let content = if it.lang == none and it.text.starts-with("#") {
//     raw(it.text, lang: "typ")
//   } else {
//     it
//   }
//   let size = if it.text.starts-with("#") { 1.1em } else { 1em }
//   box(
//     fill: rgb("#f0f0f0"),
//     inset: (x: 3pt, y: 0pt),
//     outset: (y: 4pt),
//     radius: 3pt,
//     text(font: "Berkeley Mono", size: size, fill: rgb("#c7254e"), content),
//   )
// }
//
// NOTE: Code block
#show raw.where(block: true): it => {
  set text(font: "Berkeley Mono", size: 1em)
  block(
    fill: luma(240),
    inset: 10pt,
    radius: 4pt,
    width: auto,
    it,
  )
}

// NOTE: Paragraph
#set par(
  first-line-indent: 2em,
  spacing: 1em,
  leading: 1em,
  justify: true,
  hanging-indent: 0em,
)

// #set figure(supplement: "Fig.")
#set figure(gap: 1em)

// NOTE: Text
#set text(font: "Charis", size: 10pt, lang: "en", hyphenate: auto, number-type: "old-style")

// NOTE: Margins
#set page(
  // fill: luma(50),
  margin: (
    top: 2cm,
    bottom: 2cm,
    left: 2.5cm,
    right: 2.5cm,
  ),
  numbering: "1 of 1",
  number-align: center,
  background: context {
    if here().page() == 2 {
      let pw = page.width
      let ph = page.height
      place(left + horizon, dy: -3cm, image("gallery/word_example.png", width: 50%, fit: "contain"))
      place(right + horizon, dy: -7cm, image("gallery/multi-tier_example.png", width: 50%, fit: "contain"))
      place(center + horizon, dy: 6cm, image("gallery/feat_geom.png", width: 85%, fit: "contain"))
      // White overlay dims the images to ~13% visibility (images have white bg)
      place(top + left, rect(width: pw, height: ph, fill: white.transparentize(6%)))
    }
  },
  footer: context {
    let abspage = locate(here()).page()
    if abspage != 1 {
      align(center, counter(page).display("– 1 –"))
    }
  },
)

// NOTE: Define LaTeX command/logo
#let LaTeX = {
  let A = (
    offset: (
      x: -0.33em,
      y: -0.3em,
    ),
    size: 0.7em,
  )
  let T = (
    x_offset: -0.12em,
  )
  let E = (
    x_offset: -0.2em,
    y_offset: 0.23em,
    size: 1em,
  )
  let X = (
    x_offset: -0.1em,
  )
  [L#h(A.offset.x)#text(size: A.size, baseline: A.offset.y)[A]#h(T.x_offset)T#h(E.x_offset)#text(size: E.size, baseline: E.y_offset)[E]#h(X.x_offset)X]
}

// NOTE: Define LaTeXiT command/logo
#let LaTeXiT = {
  let A = (
    offset: (
      x: -0.33em,
      y: -0.3em,
    ),
    size: 0.7em,
  )
  let T = (
    x_offset: -0.12em,
  )
  let E = (
    x_offset: -0.2em,
    y_offset: 0.23em,
    size: 1em,
  )
  let X = (
    x_offset: -0.1em,
  )
  let I = (
    x_offset: -0.1em,
  )
  [L#h(A.offset.x)#text(size: A.size, baseline: A.offset.y)[A]#h(T.x_offset)T#h(E.x_offset)#text(size: E.size, baseline: E.y_offset)[E]#h(X.x_offset)X#h(I.x_offset)#text(size: E.size, baseline: E.y_offset)[I]#h(T.x_offset)#text(size: A.size, baseline: A.offset.y, weight: 800)[T]]
}

// NOTE: Adjust heading numbering and justification
#set heading(
  numbering: "1.1.",
)

#show heading: it => {
  v(1em)
  it
  v(0.5em)
}

#show figure: it => {
  // Exclude linguistic-subexample from spacing (they're inline in table cells)
  // linguistic-example figures should still get spacing like other figures
  if it.kind == "linguistic-subexample" {
    it
  } else {
    v(1em)
    it
    v(1em)
  }
}

#show grid: it => {
  v(1em)
  it
  v(1em)
}

#let abstract(body) = {
  align(center)[*Abstract*]
  v(0.5em)
  align(center)[
    #block(width: 85%)[
      #align(left)[
        #par(justify: true, leading: 0.8em, first-line-indent: 0pt)[
          #set text(size: 0.9em)
          #body
        ]
      ]
    ]
  ]
  v(1em)
}

// NOTE: Link colors
#show link: set text(fill: blue)
#show ref: set text(fill: rgb(200, 0, 0))

#let version = text(size: 0.8em)[`v 0.8.5`]

// NOTE: Begin doc here
#title([#logo #h(1fr) #version])
_A toolkit to create phonological representations in Typst_

#grid(
  columns: (1fr, auto),
  [Guilherme D. Garcia #link("https://orcid.org/0000-0003-1412-3856")[#box(baseline: 20%, image("orcid.svg", height: 1em))]\
    #par(leading: 0.8em, first-line-indent: 0pt)[#text(
      size: 0.7em,
    )[Pavillon Charles-De Koninck, 1030, Bureau DKN-3267\
      Département de langues, linguistique et traduction, #smallcaps[Université Laval] \
      Avenue des Sciences-Humaines, Québec QC, Canada\
      #fa-earth-americas() #link("https://gdgarcia.ca")[`gdgarcia.ca`] #fa-github() #link(
        "https://github.com/guilhermegarcia",
      )[`guilhermegarcia`] #fa-envelope() #link(
        "mailto: guilherme.garcia@lli.ulaval.ca",
      )[`guilherme.garcia@lli.ulaval.ca`]]]],
  [#link("https://doi.org/10.5281/zenodo.17971031")[#image("extras/zenodo-badge.svg", height: 1em)]

  ],
)

#v(10em)

#abstract[
  Creating high-quality phonological representations in academic documents is often time-consuming and requires juggling multiple tools and #LaTeX packages (most notably `TikZ`). This vignette introduces #logo, an open-source Typst package designed to streamline the creation of phonological structures while maintaining typographical precision. The package provides intuitive functions for IPA transcription (supporting `tipa` input conventions), IPA vowel charts and consonant tables with built-in language inventories and flexible arrows, prosodic representations (syllables, moras, feet, prosodic words, metrical grids), sonority profiles, autosegmental phonology (feature spreading, tone, delinking), multi-tier representations for complex non-linear structures such as Government Phonology and CV phonology, feature geometry, SPE feature matrices, Optimality Theory tableaux, Harmonic Grammar, Noisy Harmonic Grammar, Maximum Entropy grammars, and Hasse diagrams for constraint rankings. The package also includes numbered linguistic examples and a collection of helper symbols for Greek letters and arrows. All functions prioritize minimal input syntax while automatically handling typographical challenges such as dynamic spacing and proper alignment. The font used by the package can be customized globally. #logo aims to reduce cognitive load in document preparation, allowing phonologists to focus on content rather than formatting. The package is freely available through Typst's package repository and is under active development.
]

#v(3em)

// #align(center, text(size: 0.85em)[
//   How to keep track of updates? See table of contents.
//
//   #new-dot = something new #h(1.5em) #recent-dot = something recent])


#pagebreak()

#heading(numbering: none, outlined: false)[Questions, suggestions, bugs]

Any questions, comments or suggestions should be posted to the repository below (issues). All the bugs you find will help improve the package! Simply #link("https://github.com/guilhermegarcia/phonokit/issues")[open an issue].

#v(2em)

#fa-earth-americas() #link("https://gdgarcia.ca/phonokit")[`gdgarcia.ca/phonokit`]

#fa-github() #link("https://github.com/guilhermegarcia/phonokit")[`guilhermegarcia/phonokit`]

#fa-comment() #link("https://github.com/guilhermegarcia/phonokit/discussions")[`guilhermegarcia/phonokit/discussions`]

#fa-bug() #link("https://github.com/guilhermegarcia/phonokit/issues")[`guilhermegarcia/phonokit/issues`]

#heading(numbering: none, outlined: false)[Note on development]

#logo was conceived, designed, and directed by the author. The implementation was produced with the assistance of Claude (Anthropic). All linguistic decisions, function design, and package architecture are the author's.



#heading(numbering: none, outlined: false)[Version history: what's new?]

`0.8.5` - `#geom()` and `#geom-group()`: more room for labels; trees grow with text above 12pt\
`0.8.4` - Errors for wrong references, mismatched tableaux and dangling parentheses\
`0.8.3` - `#autoseg()`: `arrow` and `dash` per link; links from multilinked tones start at the tone\
`0.8.2` - `#feat()`: leading signs (+, –, ±) spaced so feature names line up in any font\
`0.8.1` - `#vowels()`: vowel length (#box(ipa("[a:]"))), new arrows and highlights, auto nasals; `;` for #box(ipa("[ˑ]"))\
`0.8.0` - Tones (#box(ipa("[ma \\tone{51}]")), accents), #box(ipa("\\apicals")) #box(ipa("\\apicalr")), `,` stress, `empty-nucleus`; `#sound-shift()` labels; fixes\
`0.7.0` - `#consonants()`: #box(ipa("/ɥ/")), #box(ipa("/ʍ/")), alveolo-palatal column, renumbered `delete-cols`; fixes\
`0.6.1` - Prosodic trees: syllabic consonants on descenders (e.g., ŋ̍) go in the nucleus\
`0.6.0` - New function `#vowels-3d()`: rotatable 3D vowel space\
`0.5.20` - Better spacing in prosody-related functions\
`0.5.19` - General bug fixes\
`0.5.18` - German vowels: adds /ə/\
`0.5.17` - Portuguese consonants: /r/ vs. /ɾ/, no affricates\
`0.5.16` - `circle-size` argument in `#vowels()`; inventory check: `#vowels()` & `#consonants()`\
`0.5.15` - Alignment is now more accurate for `#consonants()`\
`0.5.14` - General improvements and bug fixes\
`0.5.13` - `#vowels()` and `#consonants()` now accept the `phoneme-colors`\
`0.5.12` - Several bug fixes\
`0.5.11` - `#vowels()` & `#consonants()` now accept a `lang`-only call; laterals added to `#geom()`\
`0.5.10` - Updated CeTZ dependency to 0.5.2 \
`0.5.9` - README updates and documentation refresh \
`0.5.8` - Helper for coordinates in `#multi-tier()`; updated dependencies \
`0.5.7` - Automatic node names for `#multi-tier()`; coordinate references still supported \
`0.5.6` - VOT function to create pedagogical VOT timelines \
`0.5.5` - Better alignment for numbered examples; vowel dispersion; nasal vowels; UI language support \
`0.5.4` - Minor bug fixes in tableaux after recent changes to 0-index\
`0.5.3` - Custom spacing for prosody; improved IPA coverage; more flexible tableaux \
`0.5.2` - Improved numbered examples with simpler code \
`0.5.1` - Prosodic representation in tableaux, candidate letters, gloss support, 0-indexed dashed lines \
`0.5.0` - Feature geometry with support for arrows, delinking, and highlights \
`0.4.6` - Inline ToBI function for intonational labels and titles for numbered examples \
`0.4.5` - Vowel trapezoids accept arrows and shifted vowels \
`0.4.1` - Consonants table has abbreviation argument; alignment fix in `#consonants()`\
`0.4.0` - Multi-tier representations; sorted MaxEnt candidates; helper functions for Greek letters\
`0.3.7` - Font and prosodic symbols can now be chosen; aesthetic improvements to prosodic functions \
`0.3.6` - Improved IPA symbols, distances in `#syllable()`, and `README.md` \
`0.3.5` - Numbered examples; minor improvements in IPA symbols and several fixes in documentation \
`0.3.0` - Autosegmental phonology \
`0.2.0` - Sonority, tableaux and metrical grids \
`0.0.1` - Initial release with prosodic representations and IPA module \


#pagebreak()

#outline(depth: 3, title: "Table of contents")

#pagebreak()

= Introduction <sec-intro>

This vignette introduces #logo and its functions. If you haven't used Typst yet and want to follow along, go to #link("https://typst.app")[Typst.app] to use their online editor. You may want to check their own #link("https://typst.app/docs/tutorial/")[tutorial] too (I have an introductory YouTube series #link("https://www.youtube.com/playlist?list=PL3Qku9eEGkK25vbfHx_YUpvNNogYAqt3N")[here]). This is *not* an introduction to Typst, but see @app-editor, @app-packages and @app-png in the appendix for some useful info. The GitHub repository for the package can be found at `guilhermegarcia/phonokit`. Comments and suggestions are welcome, as are bug reports (open an issue in the package's repository). The main goals of #logo are to #smallcaps("minimize effort") and #smallcaps("maximize quality").


== Installation <sec-installation>

Typst packages are always loaded the same way: using the `#import` function at the top of your `typ` document, as shown in @code-import1. Replace `X.X.X` with the version you wish to import. The `*` simply states that we want to import all functions from the package in question. See package's page on Typst's website #link("https://typst.app/universe/package/phonokit")[here]. This manual documents the latest version on GitHub, which may be ahead of the latest version on Typst Universe. If an import from `@preview` fails with a "package not found" error, use the version listed on the package's page instead, or load the package locally (@code-import2).

#figure(
  caption: [Loading a package in Typst using the official repository],
  supplement: "Code",
  kind: "code",
  ```typst
  #import "@preview/phonokit:X.X.X": *
  ```,
) <code-import1>


Alternatively, if you want the most up-to-date version and this version is ahead of the published version, download/clone the repository #link("https://github.com/guilhermegarcia/phonokit")[here] and load the package locally. This is shown in @code-import2. You simply need to import the `lib.typ` file, which is present in any package.

#figure(
  caption: [Loading a package in Typst using a local package],
  supplement: "Code",
  kind: "code",
  ```typst
  #import "phonokit/lib.typ": *
  ```,
) <code-import2>

You may need to create a symlink depending on how you structure your files. See @app-packages for more information on Typst packages in general, as they work slightly differently from what you may be used to if you use #LaTeX.

== Font <sec-font>

All functions in #logo require the Charis font @charis_sil to work as intended out of the box. Thus, if you don't have the font, you will need to install it (unless you're ok with the fallback option in Typst). However, as of version `0.3.7`, the user can set a global font to be used by the package throughout the document. @code-font shows how to set New Computer Modern as the main font for the package.

#figure(
  caption: [Choosing a different font],
  supplement: "Code",
  kind: "code",
  ```typst
  #import "@preview/phonokit:0.8.5": *
  #phonokit-init(font: "New Computer Modern") // <- add to the top of your document
  ```,
) <code-font>



= IPA module <sec-ipa-module>

IPA transcription is likely the most commonly used feature when typesetting documents in phonology. #logo accomplishes that with the `#ipa()` function, which takes a string as input. Crucially, the function uses the familiar `tipa` input @tipa, with a few exceptions (e.g., secondary stress is represented by a comma `,`, not by two double quotes `""`).


== Phonemic transcription <sec-ipa-trans>

As can be seen in @fig-ipa-examples, symbols introduced by two backslashes `\\` must not have adjacent characters. For archiphonemes, you can use `\\` followed by a capital letter of your choice. This is nice because you don't need to leave the function to render an archiphoneme, so the font will be automatically consistent across phonemes and archiphonemes. Thus, while `#ipa("N")` maps to "#ipa("N")", `#ipa("\\N")` maps to "#ipa("\\N")" --- see examples.

#figure(
  caption: [Transcriptions using `#ipa()`],
  supplement: "Code",
  kind: "code",
  table(
    columns: (auto, auto, auto),
    stroke: none,
    align: left,
    [`#ipa("DIs \\s Iz \\s @ \\s sEn.t@ns")`], ipa("DIs \\s Iz \\s @ \\s sEn.t@ns"), [_This is a sentence_],
    [`#ipa("N \\N R \\R \\I I Z \\Z")`], ipa("N \\N R \\R \\I I Z \\Z"), [_Escaped characters_],
    [`#ipa("p \\h I k \\* \\s \\t tS \\ae t \\s p \\r l iz")`],
    ipa("p \\h I k \\* \\s \\t tS \\ae t \\s p \\r l iz"),
    [_Pick, chat, please_],

    [`#ipa("'lIt \\v l \\s 'b2R \\schwar ,flaI")`], ipa("'lIt \\v l \\s 'b2R \\schwar ,flaI"), [_Little butterfly_],
    [`#ipa("/ma \\tone{55} \\s ma \\tone{35}/")`], ipa("/ma \\tone{55} \\s ma \\tone{35}/"), [_Mandarin tones 1--2_],
    [`#ipa("/ma \\tone{214} \\s ma \\tone{51}/")`], ipa("/ma \\tone{214} \\s ma \\tone{51}/"), [_Mandarin tones 3--4_],
  ),
) <fig-ipa-examples>

Tones are written with Chao's tone letters @Chao1930. As in `tipa`, `\\tone{}` takes pitch levels as digits from 1 (lowest) to 5 (highest): `\\tone{5}` gives #ipa("\\tone{5}"), and `\\tone{214}` gives the contour #ipa("\\tone{214}"). Use `\\ltone{}` for left-stem tone letters (#ipa("\\ltone{15}")), which are often used for tone sandhi. The dotted letters from `\\ntone{}` and `\\nltone{}` (#ipa("\\ntone{3}"), #ipa("\\nltone{3}")) are not part of the IPA; some transcribers use them for neutral tone. Like other commands, tone letters are separated from the rest of the input by spaces (e.g., `#ipa("ma \\tone{51}")`). Contours are drawn by the font: Charis joins a sequence of tone letters into a single glyph, but other fonts may print the letters one by one. @app-tones summarizes how tones work across #logo.

Tones can also be marked with accents over the vowel. Accents can be typed directly (`#ipa("tá tǎ")`), also on shortcuts (`É` gives #ipa("É")), or written with commands that go before the vowel, like `\\~`: `\\'` (high, #ipa("\\' a")), #raw("\\\\`") (low, #ipa("\\` a")), `\\=` (mid, #ipa("\\= a")), `\\falling` or `\\^` (#ipa("\\^ a")), `\\rising` (#ipa("\\rising a")), `\\doubleacute` (extra high, #ipa("\\doubleacute a")) and `\\doublegrave` or `\\textdoublegrave` (extra low, #ipa("\\doublegrave a")). In prosodic representations, accented vowels are nuclei like any other vowel, and `\\'` is not read as a stress mark.

For Chinese languages, the sinological apical vowels are also available, although they are not part of the IPA: `\\apicals` gives #ipa("\\apicals") (e.g., #ipa("[s \\apicals \\tone{51}]")) and `\\apicalr` gives #ipa("\\apicalr") (e.g., #ipa("[ \\:s \\apicalr \\tone{51}]")). The TIPA-style names `\\textlhtlongi` and `\\textrhtlongi` work too. Both symbols count as nuclei in prosodic representations, but they are not plotted by `#vowels()`. Some analyses treat these sounds as syllabic consonants instead (see @app-tones).

See @sec-ipa for a reference table with the main IPA symbols available. For a more comprehensive list, visit the package's repository and download `ipa_reference.pdf` inside the `extras` directory.

== Phonemic inventories

=== Consonants <sec-consonants>

Two additional functions allow users to quickly create consonant tables and vowel trapezoids given a string of phonemes. @fig-consonants-all shows every consonant the function supports, using the preset `all`. The function mirrors the pulmonic consonants table in the IPA chart with some minor changes. For example, affricates are shown when `affricates: true`, and doubly articulated consonants such as #box(ipa("/w/")) are shown inside the table (see below). Paired symbols represent voiceless and voiced consonants, respectively. A single centered symbol is used where no voicing pair is represented in that place--manner cell (e.g., sonorants, aspirated consonants, or #box(ipa("/ʍ/")) when it is alone in its cell). Shaded areas, as in the IPA chart, mark articulations judged impossible (e.g., a voiced glottal stop). The argument `abbreviate: true` shortens labels for both rows and columns.

Aspirated consonants are shown when `aspirated: true`. In cases where neither `affricates` nor `aspirated` are set to `true`, the function will omit both groups and fewer rows will be printed.

The user can either input a language#footnote[Available languages: Arabic, English, French, German, Italian, Japanese, Portuguese, Russian and Spanish (all language names are lowercase in the function). You can also use `all` to display all consonants. The same applies to the function `#vowels()`.] (e.g., `#consonants("italian")`) or a string of consonants to create a custom inventory (@fig-consonants-custom) --- the input follows the same format used by the `#ipa()` function discussed in @sec-ipa-trans, so `#ipa("\\*r")` generates "#ipa("\\*r")". Note, however, that both affricates and aspirated consonants require curly braces around them as well as `affricates: true` and `aspirated: true`, as shown in the caption of @fig-consonants-custom. As of version `0.5.13`, individual consonant symbols can be colored with `phoneme-colors`, for example `#consonants("ptk", phoneme-colors: ("p": red, "t": blue))`. Finally, the function also allows for flexible sizing with the `scale` argument.


#figure(
  caption: [`#consonants("all", affricates: true, aspirated: true, abbreviate: true)`],
  consonants("all", affricates: true, aspirated: true, abbreviate: true, scale: 0.65),
) <fig-consonants-all>

#figure(
  caption: [`#consonants("ts{ts}psS \\*r g{tS} {k \\h}", affricates: true, aspirated: true)`],
  consonants("ts{ts}psS \\*r g{tS} {k \\h}", affricates: true, aspirated: true, scale: 0.65),
) <fig-consonants-custom>

The function follows the IPA in how it classifies consonants, but it also shows some of the IPA's "other symbols" in the same table. These are the doubly articulated #box(ipa("/w/")), #box(ipa("/ɥ/")) and #box(ipa("/ʍ/")), which the IPA chart lists outside the pulmonic table because each of its columns stands for a single place of articulation.#footnote[The same reasoning explains why #box(ipa("/j/")) is in the table and #box(ipa("/w/")) is not: #box(ipa("/j/")) has a single (palatal) constriction, while #box(ipa("/w/")) combines a labial and a velar one.] In `#consonants()`, each of these symbols appears under both of its places of articulation: #box(ipa("/w/")) under bilabial and velar, #box(ipa("/ɥ/")) under bilabial and palatal, and #box(ipa("/ʍ/")) under bilabial and velar. The row is the one the IPA assigns: #box(ipa("/w/")) and #box(ipa("/ɥ/")) are approximants, and #box(ipa("/ʍ/")) is a voiceless labial-velar _fricative_, so it appears in the fricative row rather than next to #box(ipa("/w/")).#footnote[Some descriptions treat #box(ipa("/ʍ/")) as a voiceless approximant (i.e., #box(ipa("[ \\r w]"))), the voiceless counterpart of #box(ipa("/w/")). The function uses the IPA label instead, but see #cite(<ladefoged_maddieson1996>, form: "prose", supplement: [p. 326]), who describe the #box(ipa("/ʍ/")) of Scottish English (e.g., _whether_) as non-fricative and argue that the voiceless counterpart of #box(ipa("/w/")) cannot have friction at both the labial and the velar places of articulation: if it is a fricative, it is better described as a voiceless labialized velar fricative, #box(ipa("[xʷ]")).] The alveolo-palatals #box(ipa("/ɕ \\s ʑ/")) are also "other symbols" in the IPA chart, but they have a single place of articulation. They therefore get their own column, between retroflex and palatal, together with the affricates #box(ipa("/tɕ \\s dʑ/")) and #box(ipa("/tɕʰ/")). This column is only shown when the inventory contains at least one of these symbols.

A doubly articulated consonant may need a cell that is already taken. In French, for example, #box(ipa("/ɥ/")) competes with #box(ipa("/w/")) for the bilabial approximant cell and with #box(ipa("/j/")) for the palatal one. In such cases, the row is split into _storeys_, separated by dotted lines (@fig-consonants-storeys). On the right, #box(ipa("/ʍ/")) competes with #box(ipa("/x/")) for the voiceless velar fricative cell. The top storey always matches the IPA row, and each doubly articulated consonant goes in the highest storey whose cells are free under both of its places. In @fig-consonants-all, for instance, #box(ipa("/w/")) sits below #box(ipa("/ɰ/")), and #box(ipa("/ʍ/")) below #box(ipa("/ɸ/")) and #box(ipa("/x/")). Storeys are only added when needed: most inventories (English, for instance) fit in a single storey per row, and their tables look exactly like the IPA chart plus #box(ipa("/w/")).

#figure(
  caption: [`#consonants("french")` (left) and `#consonants("ptkfsxj \\*w w")` (right), both with `simplify: true`],
  grid(
    columns: 2,
    column-gutter: 1em,
    align: horizon,
    consonants("french", simplify: true, scale: 0.6), consonants("ptkfsxj \\*w w", simplify: true, scale: 0.6),
  ),
) <fig-consonants-storeys>

As of version 0.5.3, you can delete rows or columns to create a more minimal table. The relevant arguments are `delete-cols` and `delete-rows`. Both accept an array of positions (starting from 0). Positions follow the order of the full table, from bilabial (0) to glottal (11), with the alveolo-palatal column at position 6 even when it is not shown. For example, you could create a minimal table for English consonants, shown in @fig-c-min. You can also use `simplify: true` to remove all rows and columns without consonants in them.

#align(center)[
  #grid(
    columns: 1,
    gutter: 1em,
    align: (top, top),
    [
      #figure(
        caption: [Concise consonant table for English],
        [
          #consonants("english", affricates: true, delete-cols: (5, 9, 10), delete-rows: (2, 3, 5))
        ],
      ) <fig-c-min>
    ],
    [
      #figure(
        caption: [Code to generate @fig-c-min],
        supplement: "Code",
        kind: "code",
        ```typst
          #consonants("english", affricates: true, delete-cols: (5, 9, 10), delete-rows: (2, 3, 5))

        // Alternatively, use the simplify argument:
          #consonants("english", affricates: true, simplify: true)

        ```,
      )
    ],
  )
]

Certain functions have a `ui-lang` parameter for localization. French and Portuguese are supported (defaults to English). This parameter is also available in the functions `#feat-matrix()` (@spe), `#geom()` and `#geom-group()` (@geometry). @fig-c-lang, for example, is set to French. The same figure also uses the argument `phoneme-colors` (the same argument is also available for `#vowels()`, discussed below).

#align(center)[
  #grid(
    columns: 1,
    gutter: 1em,
    align: (top, top),
    [
      #figure(
        caption: [Concise consonant table for Italian in a French document],
        [
          #consonants("italian", affricates: true, simplify: true, ui-lang: "fr", phoneme-colors: (
            "f": red,
            "s": blue,
            "S": green,
          ))
        ],
      ) <fig-c-lang>
    ],
    [
      #figure(
        caption: [Code to generate @fig-c-lang],
        supplement: "Code",
        kind: "code",
        ```typst
          #consonants("italian", affricates: true,
          simplify: true,
          ui-lang: "fr",
          phoneme-colors: (
            "f": red,
            "s": blue,
            "S": green,
          ))
        ```,
      )
    ],
  )
]



=== Vowels <sec-vowels>

Both `vowels()` and `consonants()` look up preset names before interpreting custom inventories. Thus, `vowels("english")` uses a preset and `vowels("aeiou")` accepts a custom inventory, but `vowels("indonesian")` displays an error instead of a chart: it is not a preset and contains unsupported vowel symbols. The same validation applies to consonant inventories, including braced sequences. Errors list available presets and guidance for custom inventories. Validation follows tipa conversion and preserves supported nasal vowels and whitespace between symbols.

Use `lang:` when you intend a preset, for example `vowels(lang: "english")`. Unknown explicit language names also display an error instead of a chart. The rest of the document continues to compile. A positional name consisting entirely of supported inventory symbols remains indistinguishable from a custom inventory.

Besides the function `#consonants()`, the package has a function to print vowel inventories. The function `#vowels()` also accepts either a pre-defined language or a string as input. @fig-vowels-english and @fig-vowels-french show the inventories for English and French, respectively. The argument `scale` is also available here, so the user can adjust the size of the trapezoid as needed. The function can also add schematic nasalized copies. For custom strings, this happens automatically: the nasal vowels in the input are shown in a nasal layer, as in `#vowels("aãioõu")`. For preset languages, add them with `nasals: true` (currently French only); `nasals: false` hides them. These nasal positions are illustrative only and are simply offset slightly from the corresponding oral vowels to avoid overlap. Custom strings can also mark vowel length with `:` (or #ipa("ː")) and the half-long #ipa("ˑ") (typed `;`): `#vowels("i: e a: o u:")` writes each long vowel with its length mark, which hangs to the right of the vowel symbol. If a vowel appears both short and long, as in `#vowels("i i: a a: u u:")`, both are shown side by side (#ipa("i i:")), and a minimal pair spreads out around its bullet to make room. Length on a nasal vowel stays with the nasal copy: `#vowels("a ã:")` draws #ipa("[ã:]") above a plain #ipa("[a]"). A length mark with no vowel before it, as in `": a"`, gives an error. Targets in `highlight`, `arrows` and `phoneme-colors` pick a single variant: `"i:"` refers only to #ipa("[i:]"), while a bare `"i"` refers only to the short #ipa("[i]"). The two are independent characters: each targets (and colors) only its own vowel. Nasal copies can be targeted the same way (`"ã"`, `"ã:"`). Presets don't include length. As with `#consonants()`, individual vowel symbols can be colored with `phoneme-colors`, for example `#vowels("aeiou", phoneme-colors: ("i": red, "u": blue))`.

#grid(
  columns: (1fr, 1fr),
  [#align(center + bottom)[
    #figure(
      caption: [`#vowels("english", scale: 0.6)`],
      vowels("english", scale: 0.6),
    ) <fig-vowels-english>
  ]],
  [#align(center + bottom)[
    #figure(
      caption: [`#vowels("french", scale: 0.6)`],
      vowels("french", scale: 0.6),
    ) <fig-vowels-french>
  ]],
)

As of version `0.4.5`, the function `#vowels()` accepts a range of additional (optional) arguments to include arrows, shifted vowels, and highlights to a trapezoid. @fig-trapezoid-1 illustrates some of the available arguments to create a trapezoid showing diphthongs in North American English. The arguments are intuitive and self-explanatory: you can use `arrows` to draw arrows between any pair of vowels in the trapezoid. You can also choose if you want arrows to be curved (`curved: true`) or dashed (`arrow-style: dashed`). By default, arrows are straight, except between vowels that sit side by side, where a straight arrow wouldn't fit: between a minimal pair, the arrow runs under them in a U-shaped arc, and between a vowel and its long form (#ipa("[i]") and #ipa("[i:]")), it makes a wider loop. Use `curved: false` to keep every arrow straight; an arrow across a minimal pair then replaces its bullet. A straight arrow too short for its head is left out. Arrows that end at the same vowel fan out around it, so each keeps its own head. And you can specify the color for the arrows (`arrow-color`), which is set to a light blue in @fig-trapezoid-1, and the shape of their heads with `arrow-head`: `"curved-stealth"` (the default), `"stealth"`, `"triangle"`, `"barbed"` or `"straight"`. Highlighted vowels (`highlight`, `highlight-color`) sit on a colored circle, which you can resize with `circle-size` (default: `1`) if it looks too tight or too loose for your font. The circle fades out at its edge by default; use `highlight-style: "solid"` for a hard edge.

#grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  align: (top, top),
  [
    #figure(
      caption: [Code to generate @fig-trapezoid-1],
      supplement: "Code",
      kind: "code",
      ```typst
      #vowels(
          "english",
          arrows: (
            ("a", "U"),
            ("a", "I"),
            ("e", "I"),
            ("O", "I"),
            ("o", "U"),
          ),
          arrow-color: blue.lighten(60%),
          curved: true,
          highlight: ("a", "e", "o", "O"),
          highlight-color: blue.lighten(80%),
          phoneme-colors: (
            "i": red, "u": orange
          ),
        )
      ```,
    )
  ],
  [
    #figure(
      caption: [Diphthongs in North American English],
      [#vowels(
          "english",
          arrows: (
            ("a", "U"),
            ("a", "I"),
            ("e", "I"),
            ("O", "I"),
            ("o", "U"),
          ),
          arrow-color: blue.lighten(60%),
          curved: true,
          highlight: ("a", "e", "o", "O"),
          highlight-color: blue.lighten(80%),
          phoneme-colors: ("i": red, "u": orange),
        )
      ],
    ) <fig-trapezoid-1>
  ],
)

The function `#vowels()` places vowels in predetermined locations in the trapezoid, as expected. However, as of version `0.4.5`, you can also shift vowels, which allows for a much higher degree of flexibility when illustrating dialectal variation, for example. The argument `shift`, shown in the code next to @fig-trapezoid-2, allows you to specify a vowel as well as a shift from its original position. Shifted vowels can then be independently targeted by the `highlight` argument, just like any other vowel in the trapezoid. In addition, you can customize arrows to target shifted vowels by using the same shifted values you defined for each vowel. Finally, shifted vowels can have their color and size adjusted with `shift-color` and `shift-size`, respectively (but note that all shifted vowels will share the same color and size). In the example shown in @fig-trapezoid-2, a custom vowel inventory is illustrated with three shifted vowels (in #text(fill: blue.darken(20%))[dark blue]). The trapezoid also shows how to change the color and style of arrows.

As is often the case, a figure can quickly become too crowded. Once we start adding arrows and shifted vowels, a trapezoid may be less clear given the amount of information displayed. @fig-trapezoid-2 (bottom) shows how you can simplify the representation by removing grid lines (`rows` and `cols`). Last but not least, notice that the trapezoid at the bottom in @fig-trapezoid-2 is scaled down to `0.4` (by default, `#vowels()` uses `scale: 0.7`). Everything in the trapezoid scales down or up accordingly.



#grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  align: (top, top),
  [
    #figure(
      caption: [Code to generate @fig-trapezoid-2],
      supplement: "Code",
      kind: "code",
      ```typst
      #vowels(
          "aeiouIU",
          arrows: (
            ("a", ("U", -0.6, -0.3)),
            ("a", ("U", -0.3, -0.7)),
          ),
          arrow-color: blue.lighten(40%),
          arrow-style: "dashed",
          curved: true,
          shift: (
            ("a", 0.6, 0.3),
            ("U", -0.6, -0.3),
            ("U", -0.3, -0.7),
          ),
          shift-size: 1.5em,
          shift-color: blue.darken(20%),
          highlight: ("a", ("U", -0.6, -0.3)),
          highlight-color: blue.lighten(90%),
          rows: 0, // Fig at the bottom with
          cols: 0, // no grid lines
        )
      ```,
    )
  ],
  [
    #figure(
      caption: [Flexible arrows and shifted vowels],
      [#vowels(
          "aeiouIU",
          arrows: (
            ("a", ("U", -0.6, -0.3)),
            ("a", ("U", -0.3, -0.7)),
          ),
          arrow-color: blue.lighten(40%),
          arrow-style: "dashed",
          curved: true,
          shift: (
            ("a", 0.6, 0.3),
            ("U", -0.6, -0.3),
            ("U", -0.3, -0.7),
          ),
          shift-size: 1.5em,
          shift-color: blue.darken(20%),
          highlight: ("a", ("U", -0.6, -0.3)),
          highlight-color: blue.lighten(90%),
        )

        #vowels(
          "aeiouIU",
          arrows: (
            ("a", ("U", -0.6, -0.3)),
            ("a", ("U", -0.3, -0.7)),
          ),
          arrow-color: blue.lighten(40%),
          arrow-style: "dashed",
          curved: true,
          shift: (
            ("a", 0.6, 0.3),
            ("U", -0.6, -0.3),
            ("U", -0.3, -0.7),
          ),
          shift-size: 1.5em,
          shift-color: blue.darken(20%),
          highlight: ("a", ("U", -0.6, -0.3)),
          highlight-color: blue.lighten(90%),
          rows: 0,
          cols: 0,
          scale: 0.4,
        )
      ],
    ) <fig-trapezoid-2>
  ],
)

=== 3D vowel space <sec-vowels-3d>

As of version `0.6.0`, the function `#vowels-3d()` adds a third dimension to the trapezoid: rounding. It is based on the vowel space proposed by #cite(<ladefoged_maddieson1996>, form: "prose", supplement: [p. 283]), where the familiar trapezoid is extruded into a prism. The front face of the prism is unrounded, and the back face is rounded. Front vowels sit on the left face of the prism, back vowels sit on the right face, and their depth reflects their degree of rounding: /i/ is the least rounded vowel and /u/ the most rounded one, while the low vowels /a/ and /ɒ/ meet halfway. Schwa is the only vowel inside the prism, halfway between the two faces. Edges hidden from the current viewpoint are dashed, as in @fig-vowels-3d.

The function supports nine vowels: /i e ɛ a u o ɔ ɒ ə/. By default, all nine are plotted, so `#vowels-3d()` needs no arguments. A subset of them can be passed as the first argument using the same tipa-style input as `#ipa()`, for example `#vowels-3d("ieau")`. Unlike `#vowels()`, the function does not accept language names: any other vowel, or a name such as `"english"`, produces an error listing the nine available vowels.

The view is controlled by two angles. `rotation` spins the prism around its vertical axis: `0deg` shows it straight-on, positive values send the rounded face to the left, and negative values send it to the right. The default (`30deg`) reproduces the view in #cite(<ladefoged_maddieson1996>, form: "prose"). `tilt` sets how far above the prism we are looking from (default: `20deg`); negative values look at it from below. Both arguments accept either an angle or a plain number of degrees, so `rotation: 30` is the same as `rotation: 30deg`. As with `#vowels()`, `scale`, `width`, `height`, `rows`, and `cols` are also available.

#grid(
  columns: (1fr, 1fr),
  [#align(center + bottom)[
    #figure(
      caption: [`#vowels-3d(scale: 0.6)`],
      vowels-3d(scale: 0.6),
    ) <fig-vowels-3d>
  ]],
  [#align(center + bottom)[
    #figure(
      caption: [`#vowels-3d(.., tilt: 35deg, ..)`],
      vowels-3d("ieau@", rotation: -40deg, tilt: 35deg, scale: 0.6),
    ) <fig-vowels-3d-rotated>
  ]],
)

To reinforce the 3D effect, vowels farther from the viewer are drawn smaller: in angled views such as the default, a vowel at the very back of the prism is drawn at 70% of its size, and vowels in between shrink gradually. Distance is recomputed for every combination of `rotation` and `tilt`, so the same vowel can be large in one view and small in another. In @fig-vowels-3d-cue, for example, the prism is rotated by `60deg`, which brings the unrounded front vowels close to the viewer and pushes the rounded back vowels away: compare the size of /e/ and /o/ in the two figures. Only vowel symbols and their dots are affected: lines keep their length and thickness, and nearer vowels are drawn on top of farther ones when they overlap. The effect fades out automatically as the view approaches a flat front (or back) view, where the prism looks like a regular trapezoid and differences in size would have no visible depth to explain them: `#vowels-3d(rotation: 0, tilt: 0)`, for instance, shows all vowels at the same size. Views from the top, the bottom, or the side keep the effect, since there the size of each vowel conveys the dimension that is hidden (height or front/back position). To turn the effect off in any view, use `depth-cue: false`.

#grid(
  columns: (1fr, 1fr),
  [#align(center + bottom)[
    #figure(
      caption: [`rotation: 60deg, depth-cue: false`],
      vowels-3d(rotation: 60deg, depth-cue: false, scale: 0.5),
    )
  ]],
  [#align(center + bottom)[
    #figure(
      caption: [`rotation: 60deg, depth-cue: true`],
      vowels-3d(rotation: 60deg, scale: 0.5),
    ) <fig-vowels-3d-cue>
  ]],
)

Because `rotation` is an ordinary argument, a rotating prism can be shown in a presentation by generating one slide per angle. The loop in @code-vowels-3d-spin creates 36 pages, one every 10 degrees, starting at the default view and completing a full turn. Placing the figure inside a box of fixed size keeps it centered as its outline changes from one angle to the next.

#figure(
  caption: [Rotating `#vowels-3d()` across several pages],
  supplement: "Code",
  kind: "code",
  ```typst
  #for r in range(30, 390, step: 10) {
    page(align(center + horizon, box(
      width: 12cm, height: 7cm,
      align(center + horizon, vowels-3d(rotation: r)),
    )))
  }
  ```,
) <code-vowels-3d-spin>

= Phonetics <phonetics>

== Sound shifts <sec-sound-shift>

The function `#sound-shift()` is meant for cases where a vowel trapezoid is no longer the best fit. This is often the case when we want to draw a schematic chain shift, merger, or split in which symbols must be placed freely in two-dimensional space. In `#sound-shift()`, each node is defined by a label and a position, and arrows connect nodes by referring to those labels directly. Optional arguments make it possible to curve arrows, circle nodes, and scale the whole representation up or down. @fig-sound-shift shows a simple schematic representation of the Northern Cities Shift @labov2008atlas.

#grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  align: (horizon, horizon),
  [
    #figure(
      caption: [Code to generate @fig-sound-shift],
      supplement: "Code",
      kind: "code",
      ```typst
      #sound-shift(
        nodes: (
          (label: "I", at: (-4.2, 2.8)),
          (label: "E", at: (-1.9, 1.0)),
          (label: "2", at: (0.9, 1.0)),
          (label: "O", at: (3.8, 1.0)),
          (label: "A", at: (2.4, -1.5)),
          (label: "\\ae", at: (-1.0, -1.5)),
        ),
        arrows: (
          ("E", "2"),
          ("2", "O"),
          ("O", "A"),
          ("A", "\\ae"),
          ("I", "E"),
          (from: "\\ae", to: "I", curved: true, curve: 0.28),
        ),
        scale: 0.7,
        highlights: ("A",),
      )
      ```,
    )
  ],
  [
    #figure(
      caption: [Schematic sound shift],
      sound-shift(
        nodes: (
          (label: "I", at: (-4.2, 2.8)),
          (label: "E", at: (-1.9, 1.0)),
          (label: "2", at: (0.9, 1.0)),
          (label: "O", at: (3.8, 1.0)),
          (label: "A", at: (2.4, -1.5)),
          (label: "\\ae", at: (-1.0, -1.5)),
        ),
        arrows: (
          ("E", "2"),
          ("2", "O"),
          ("O", "A"),
          ("A", "\\ae"),
          ("I", "E"),
          (from: "\\ae", to: "I", curved: true, curve: 0.28),
        ),
        scale: 0.7,
        highlights: ("A",),
      ),
    ) <fig-sound-shift>
  ],
)

== Voice Onset Time <vot>

The function `#vot()` creates schematic timelines to illustrate negative, zero, and positive voice onset time values. This can be useful in introductory phonetics and phonology courses when discussing prevoicing, release, aspiration, and the onset of voicing. As shown in @code-vot and @fig-vot, a minimal diagram for a negative VOT of -70 ms can be generated with `#vot(-70)`, but the function also supports localized labels, optional segmental annotation below each interval, and a range of aesthetic adjustments such as fill color and the display of schematic voicing waves. The resulting diagrams are intended as pedagogical illustrations rather than as direct plots from acoustic measurements, of course. Finally, as with other functions in #logo, you can scale it up or down with the `scale` argument.

#align(center)[
  #figure(
    caption: [Code to generate the four VOT diagrams in @fig-vot],
    supplement: "Code",
    kind: "code",
    ```typst
    // minimalist function
    #vot(-70)

    // support for French and Portuguese labels
    #vot(0, ui-lang: "pt")

    // annotate diagram using IPA symbols
    #vot(60, closure-segment: "t", interval-segment: "\\h", vowel-segment: "\\ae")

    // various arguments to customize diagrams
    #vot(
     25,
     ui-lang: "fr",
     voicing: false, // optionally hide illustrative waves
     fill-closure: blue.lighten(50%).desaturate(30%),
     fill-vowel: yellow.lighten(10%),

    )
    ```,
  ) <code-vot>
]

#figure(caption: [Examples of the `#vot()` function], grid(
  columns: 2,
  gutter: 2em,
  align: center + horizon,
  vot(-70), vot(0, ui-lang: "pt"),
  vot(60, closure-segment: "t", interval-segment: "\\h", vowel-segment: "\\ae"),
  vot(
    25,
    ui-lang: "fr",
    voicing: false,
    fill-closure: blue.lighten(50%).desaturate(30%),
    fill-vowel: yellow.lighten(10%),
  ),
)) <fig-vot>




== Vowel dispersion <dispersion>

The function `#formants()` creates a vowel plot to illustrate vowel dispersion. The function makes use of the great Lilaq package @lilaq. This can be handy in introductory phonology/phonetics courses to demonstrate how vowels overlap depending on how variable their F1 and F2 formant values are. The function allows for a number of arguments, including the standard deviation used for synthetic jitter (`sd` for F1, and `sd2` for F2 when specified; otherwise both use the same value) and the number of samples (defaults to 10 per vowel). Vowel labels represent mean F1 and F2 values. As with `#vowels()`, preset languages are also available, as shown in @fig-dispersion. These preset values are schematic and intended only for pedagogical illustration. For the same reason, length marks are ignored: `#formants("i: e a:")` plots #ipa("[i]"), #ipa("[e]") and #ipa("[a]"). Several arguments are also available for aesthetic adjustments (point sizes, color, transparency, optional ellipses, etc.). You can also scale it up or down using the `scale` argument. Some of the available arguments are shown in @code-dispersion, but the user should explore the function to experiment with the remaining arguments.


#align(center)[
  #figure(
    caption: [Code to generate the two plots in @fig-dispersion],
    supplement: "Code",
    kind: "code",
    ```typst
    #formants("italian", scale: 0.6, ellipse: true, axis-size: 1.3em),
    #formants("english", point-size: 100,
      point-color: luma(150),
      axis-size: 1.3em,
      vowel-size: 2.8em,
      grid: false,
      scale: 0.6
    )
    ```,
  ) <code-dispersion>
]

#figure(
  caption: [Vowel dispersion illustration],
  grid(
    columns: 2,
    gutter: 2em,
    align: center + horizon,
    formants("italian", scale: 0.6, ellipse: true, axis-size: 1.3em),
    formants(
      "english",
      point-size: 100,
      point-color: luma(150),
      axis-size: 1.3em,
      vowel-size: 2.8em,
      grid: false,
      scale: 0.6,
    ),
  ),
) <fig-dispersion>

Note that the F1-F2 values used in `#formants()` are illustrative, and only serve as a pedagogical tool. The user may want to use the `seed` argument (default: `1`) to ensure that multiple figures use identical F1-F2 values to reproduce the same vowel positions.

If you would like to plot actual vowels from a real file, `#formants()` can also be used. The `source` argument can read a `csv` file and plot the vowels in it, as long as your file contains a header with `vowel`, `f1`, and `f2` columns. It's OK if the file has other columns, but these three are necessary.#footnote[In `csv` mode, vowel means are computed directly from the observed F1 and F2 values for each vowel category, and ellipses use sample standard deviations.] @fig-file shows an example of the expected `csv` format.

#align(center)[
  #figure(
    caption: [A sample `csv` file with vowel formants],
    gap: 1em,
    supplement: "Code",
    kind: "code",
    ```typst
    vowel,f1,f2,speaker
    i,342,2322,s1
    i,360,2260,s2
    i,334,2350,s3
    i,351,2295,s4
    i,347,2310,s5
    e,476,2089,s1
    e,500,2040,s2

    ```,
  ) <fig-file>
]

Once you have your `csv` file, you can pass it to `#formants()` via the `csv()` function. Here, the file `formants_sample.csv` sits inside the `extras/` directory. The path to the file goes inside `csv()`. This is shown in @code-csv.

#align(center)[
  #grid(
    columns: 1,
    gutter: 1em,
    align: (center + horizon),
    [

      #figure(
        caption: [Code to generate @fig-csv],
        supplement: "Code",
        kind: "code",
      )[
        ```typst
        #formants(source: csv("extras/formants_sample.csv"), scale: 0.8)
        ```
      ] <code-csv>
    ],
    [
      #figure(caption: [Vowels plotted from a `csv` file])[
        #formants(source: csv("extras/formants_sample.csv"), scale: 0.8)
      ] <fig-csv>
    ],
  )
]


= SPE <spe>

Rewrite rules can be very complex, and an excellent package already exists to deal with their complexity in Typst #cite(<linphon>, supplement: [#link("https://typst.app/universe/package/linphon")[`linphon`]]). The problem is that, like autosegmental representations, too many degrees of freedom exist in SPE-like representations, not to mention the variation across scholars when it comes to symbols, brackets, etc. On the plus side, you can do a lot simply by employing primitives that already exist (e.g., matrices and arrows), so SPE rules are not as challenging to typeset as some other non-linear structures in phonology (at least simpler rules...). For that reason, #logo only has two primitive functions to help create feature matrices, which in turn can be combined to form SPE-style rules @chomsky1968spe.


#figure(
  gap: 1em,
  caption: [Generating matrices for the phonemes in "patchy", shown in @fig-max-feat],
  supplement: "Code",
  kind: "code",
  `#feat-matrix("p") #feat-matrix("\\ae") #feat-matrix("\\t tS") #feat-matrix("i")`,
) <feat-matrix>


The first function is `#feat-matrix()`, shown in @feat-matrix. It outputs the maximal feature matrix for a given phoneme (with the option for 0 values if `all: true`). This can be useful in introductory courses, where students are introduced to the notion of distinctive features. The function is not able to compute _minimal_ matrices, i.e., it can't figure out that feature A entails feature B given inventory I,#footnote[But see the #link("https://gdgarcia.ca/fonology")[Fonology] package for R @fonology.] but it can be used in sequence to represent matrices for a given word, for example --- see @fig-max-feat. The user is free to adjust the inventory of features and their values, since there's variation in the literature. The function is based on the features in #cite(<hayes2009introductory>, form: "prose").

#figure(
  gap: 2em,
  caption: [Matrices for the phonemes in the word "patchy"],
  [#feat-matrix("p") #feat-matrix("\\ae") #feat-matrix("\\t tS") #feat-matrix("i")],
) <fig-max-feat>



Next, the function `#feat()` creates a matrix given a set of features. This is the function used in a rewrite rule, for example. The assimilation rule in @fig-spe is achieved with the code shown in @fig-spe-code --- notice that `alpha` notation requires a specific syntax, i.e., `X + "feat"` or `X + [#smallcaps("feat")]` if you prefer to use small caps. A helper function, `#blank()`, adds a long underline for the context of application in the rule. Likewise, `#a-r` adds an arrow using New Computer Modern (other arrows are available, such as `#a-l` #a-l, `#a-u` #a-u, `#a-d` #a-d, `#a-lr` #a-lr, `#a-sr` #a-sr); see @sec-arrows. Leading signs (+, –, ±) are spaced so that feature names line up whatever the font. Matrices are centered by default; to left-align them, add `#set math.vec(align: left)` to your document.

#figure(
  caption: [Nasal place assimilation using `#feat()`],
  supplement: "Code",
  kind: "code",
  ```typst
  #feat("+son", "–approx") #a-r
    #feat(sym.alpha + [#smallcaps("place")]) / #blank()\]#sub[#sym.sigma]
    #feat("–son", "–cont", "–del rel", sym.alpha + [#smallcaps("place")])
  ```,
) <fig-spe-code>

#figure(
  // placement: auto,
  caption: [A nasal place assimilation rule],
  [#feat("+son", "–approx") #a-r
    #feat(sym.alpha + [#smallcaps("place")]) / #blank()\]#sub[#sym.sigma]
    #feat("–son", "–cont", "–del rel", sym.alpha + [#smallcaps("place")])],
) <fig-spe>




= Prosody module <sec-prosody>

== Sonority

When discussing the sonority principle in introductory phonology courses, it is often useful to illustrate relative sonority with a visual representation. The function `#sonority()`, based on the Fonology package for R @fonology, plots phonemes and their relative sonority profiles. The function is based on the sonority scale in #cite(<parker_sonority_2011>, form: "prose", supplement: [p. 18]). You may want to customize the sonority scale in question to your needs and preferences. In that case, download or clone the package and adjust the scale as needed in the source code (`sonority.typ`).

#figure(
  caption: [`#sonority("vA \\*r .sI.ti", scale: 0.7)`],
  sonority("vA \\*r .sI.ti", scale: 0.7),
) <fig-son1>

@fig-son1 shows an example for the word "varsity". If syllable boundaries are detected in the input, the function alternates between white and gray fills to distinguish each syllable. If no boundaries are detected, all boxes will be white by default.

== Syllables

We start with an essential representation, namely the syllable. Two options are available: `#syllable()` for a classic onset-rhyme representation (@fig-syl1), and `#mora(..., coda: true)` for a moraic representation (@fig-syl2). The latter option allows you to define whether or not codas project a mora (`coda: true`). These two functions are used for single-syllable representations only. As can be seen in the figures, these functions take as input a string that should be familiar given the discussion about `#ipa()` in @sec-ipa-trans.

#grid(
  columns: (1fr, 1.2fr),
  [#align(center + bottom)[
    #figure(
      caption: [`#syllable("\\t tS \\ae t")`],
      syllable("\\t tS \\ae t", scale: 0.9),
    ) <fig-syl1>
  ]],
  [#align(center + bottom)[
    #figure(
      caption: [`#mora("\\t tS \\ae t", coda: true)`],
      mora("\\t tS \\ae t", coda: true, scale: 0.9),
    ) <fig-syl2>
  ]],
)


Vowel length is also represented in both `#syllable()` and `#mora()`, as can be seen in @fig-syl-long and @fig-mora-long, respectively. The crucial element here is the use of `:`, which triggers the #ipa(":") symbol for both representations. In the moraic representation, two moras branch out of the vowel, as expected.

#grid(
  columns: (1fr, 1fr),
  [#align(center + bottom)[
    #figure(
      caption: [`#syllable("tR \\~ a:m")`],
      syllable("tR \\~ a:m", scale: 0.9),
    ) <fig-syl-long>
  ]],
  [#align(center + bottom)[
    #figure(
      caption: [`#mora("tR \\~ a:m", coda: true)`],
      mora("tR \\~ a:m", coda: true, scale: 0.9),
    ) <fig-mora-long>
  ]],
)

Tone letters (@sec-ipa-trans) can be added to any syllable. Since Chao letters describe the syllable as a whole, all prosodic representations show them as a subscript on #sym.sigma, wherever they were typed: `man \\tone{51}` and `ma \\tone{51}n` give the same tree. Tone letters are never segments, so they never project a mora (@fig-syl-tone and @fig-mora-tone). See @app-tones for tones in other functions.

#grid(
  columns: (1fr, 1.3fr),
  [#align(center + bottom)[
    #figure(
      caption: [`#syllable("man \\tone{51}")`],
      syllable("man \\tone{51}", scale: 0.9),
    ) <fig-syl-tone>
  ]],
  [#align(center + bottom)[
    #figure(
      caption: [`#mora("man \\tone{51}", coda: true)`],
      mora("man \\tone{51}", coda: true, scale: 0.9),
    ) <fig-mora-tone>
  ]],
)

Every syllable needs a nucleus: a vowel or a syllabic consonant (e.g., `\\v m`). If none is found, the prosodic functions show a warning instead of a tree. Analyses with empty nuclei, as in Government Phonology @kaye1990constituent, can use `empty-nucleus: true` in `#syllable()`, `#foot()` and `#word()`, which draws an N with no segment under it. @fig-empty-nucleus shows French _petit_ #ipa("[pti]") with an empty nucleus in its first syllable. The moraic functions don't have this option.

#figure(
  caption: [`#foot("p.'ti", empty-nucleus: true)`],
  foot("p.'ti", empty-nucleus: true, scale: 0.9),
) <fig-empty-nucleus>


The dimensions of each representation adjust as a function of how many segments are found in the input. As such, more complex onsets, nuclei or codas result in wider representations that respect a safe and consistent between-segment distance. @fig-syl3 illustrates this with an extreme example.

#figure(
  caption: [How spacing is managed],
  syllable("xxxxxaaaaaxxxxx", scale: 0.9),
) <fig-syl3>



We often need to adjust the size of a representation as a whole. But doing so can be problematic if the text and the representation itself behave independently. Here, however, representations can be easily adjusted with the argument `scale`, which takes care of both line width and text size. Examples are shown in @fig-scale075, @fig-scale05 and @fig-scale025.


#grid(
  columns: (1fr, 1fr, 1fr),
  [#align(center + bottom)[
    #figure(
      syllable("\\t tS \\ae t", scale: 0.75),
      caption: [Scale 0.75],
    )<fig-scale075>
  ]],
  [#align(center + bottom)[
    #figure(
      syllable("\\t tS \\ae t", scale: 0.5),
      caption: [Scale 0.5],
    )<fig-scale05>
  ]],
  [#align(center + bottom)[
    #figure(
      syllable("\\t tS \\ae t", scale: 0.25),
      caption: [Scale 0.25],
    )<fig-scale025>
  ]],
)


== Feet

Next, we examine metrical feet (@fig-ft1 and @fig-ft2). These functions are designed to deal with a single foot where all syllables are footed by definition, since unfooted syllables have nowhere to attach to (see @sec-pwd). A period `.` is used in the code to indicate syllabification and a single apostrophe `'` is used to indicate which syllable is the head of the foot (a comma `,` for secondary stress works too). A foot has a single head, so marking two of its syllables gives a warning, as does a stress mark anywhere other than the start of a syllable. This allows us to easily create trochees and iambs. Naturally, you are free to generate non-binary feet, as the function can handle them as well (dactyls in @fig-ft3 and @fig-ft4).

#v(2em)
#important(title: "Can I choose my own symbols?")[
  _Yes_. If you prefer "Ft" instead of #sym.Sigma, for example, see @sec-symbols.
]

#grid(
  columns: (1fr, 1fr),
  [#align(center + bottom)[
    #figure(
      caption: [`#foot("'p \\h \\ae.\\*r Is")`],
      foot("'p \\h \\ae.\\*r Is", scale: 0.9),
    ) <fig-ft1>
  ]],
  [#align(center + bottom)[
    #figure(
      caption: [`#foot-mora("po.'Ral", coda: true)`],
      foot-mora("po.'Ral", coda: true, scale: 0.9),
    ) <fig-ft2>
  ]],
)

#grid(
  columns: (1fr, 1fr),
  [#align(center + bottom)[
    #figure(
      caption: [`#foot("'po.Ra.ma")`],
      foot("'po.Ra.ma", scale: 0.9),
    ) <fig-ft3>
  ]],
  [#align(center + bottom)[
    #figure(
      caption: [`#foot-mora("'po.Ra.ma")`],
      foot-mora("'po.Ra.ma", coda: true, scale: 0.9),
    ) <fig-ft4>
  ]],
)


Geminates are also represented by the functions `#foot()` and `#foot-mora()`. In onset-rhyme representations, a geminate will be linked to the coda and the following onset, as expected. In moraic representations, the user will probably want to define `coda: true` to represent geminates in a traditional fashion. @fig-ft5 and @fig-ft6 show a disyllabic word containing a geminate in both onset-rhyme and moraic representations.

#grid(
  columns: (1fr, 1fr),
  [#align(center + bottom)[
    #figure(
      caption: [`#foot("'pot.ta")`],
      foot("'pot.ta", scale: 0.9),
    ) <fig-ft5>
  ]],
  [#align(center + bottom)[
    #figure(
      caption: [`#foot-mora("'pot.ta", coda: true)`],
      foot-mora("'pot.ta", coda: true, scale: 0.9),
    ) <fig-ft6>
  ]],
)


Extreme cases are important to test how adaptable the function is when it comes to line crossings, a key problem in prosodic representations. When the head of a domain (the foot here) is at an edge of a long string, it is challenging to avoid crossing or overlapping lines. As can be seen in @fig-ft7, the height of $Sigma$ is proportional to the width of the representation to avoid superposition of lines (this is the default behavior, `spacing: "auto"`, discussed below).


#figure(
  caption: [An extreme case],
  foot("'xa.xa.xa.xa.xa.xa.xa.xa.xa.xa.xa.xa", scale: 0.7),
)<fig-ft7>


== Prosodic words <sec-pwd>

Finally, we arrive at prosodic words (PWd), which bring together syllables and feet. This is where the user has more options, given the metrical parameters involved. Parentheses `()` are used to define feet, which means that any syllable _outside_ the foot will be linked directly to the PWd. Next, an apostrophe `'` (primary stress) or a comma `,` (secondary stress) is used to indicate the head of each foot. The foot that contains `'` is the head of the PWd. If no foot contains `'`, or if more than one does, the argument `foot: "R"` or `foot: "L"` determines which foot contains the primary stress in the word (@fig-wd4 and @fig-wd3). For example, `#word("(,po.Ra).('ma.pa)", foot: "L")` still has its PWd head on the second foot.



#grid(
  columns: (1fr, 1fr),
  rows: 2,
  inset: 2em,
  [#align(center + bottom)[
    #figure(
      caption: [`#word("('po.Ra).ma")`],
      word("('po.Ra).ma", scale: 0.9),
    ) <fig-wd1>
  ]],
  [#align(center + bottom)[
    #figure(
      caption: [`#word-mora("('po.Ra).ma")`],
      word-mora("('po.Ra).ma", coda: true, scale: 0.9),
    ) <fig-wd2>
  ]],

  [#align(center + bottom)[
    #figure(
      caption: [When `foot: "L"`],
      word-mora("('po.Ra).('ma.pa)", foot: "L", scale: 0.9),
    ) <fig-wd4>
  ]],
  [#align(center + bottom)[
    #figure(
      caption: [When `foot: "R"` (default)],
      word("('po.Ra).('ma.pa)", foot: "R", scale: 0.9),
    ) <fig-wd3>
  ]],
)

// === Extreme scenarios

It is worth noting that _all_ lines are straight in the prosody module (this is by design), so curved lines are not a possibility. Consequently, in extreme scenarios, e.g., where an unfooted syllable is _very_ far away from the head foot of a given PWd, the height of the representation will be adjusted accordingly to avoid line crossings. This will inevitably create taller figures, as already mentioned. @fig-extreme presents a hypothetical scenario to demonstrate how the function deals with extreme cases.

#figure(
  caption: [Unfooted syllable far away from head foot],
  word("xa.(xa.xa)(xa.xa)(xa.xa)(xa.xa)", scale: 0.7),
) <fig-extreme>

As of version 0.5.3, you can also adjust the vertical spacing between prosodic levels in the functions discussed above. While each function is designed to optimize vertical spacing, you might have your own preferences, so the argument `distance` allows for some adjustments in the form of an array where you specify the level you wish to target and the change in the spacing. Levels begin from 0 and from the top, so when using `#word()`, level 0 targets the prosodic word, level 1 targets the foot (if it's present), and so on. The distance is then relative to the defaults, such that `distance: ((0, 1.2),)` would increase the distance of the prosodic word level by 20%, and `distance: ((0, 0.8),)` would reduce it by 20%. What is scaled is the visible line between two levels, and that line never gets shorter than a small minimum, so you can't make a line disappear (negative numbers aren't allowed, either).

As of version 0.5.20, vertical spacing adapts to each representation by default (`spacing: "auto"`): a line never gets shorter than the line directly below it, wider branches get more height so they don't flatten out, and levels that aren't present (e.g., feet in `#word("trist")`) take up no space. If you'd rather have constant spacing, for instance to align two representations side by side, use `spacing: "fixed"`. In both cases, `distance` is applied on top.

#grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  align: (bottom + center, bottom + center),
  [
    #figure(
      caption: [Code to generate @fig-pwd-space],
      supplement: "Code",
      kind: "code",
    )[
      ```typst
      #word(
        "(pa.ra)(pa.ra)",
        distance: (
          (0, 0.7), // PWd
          (1, 0.9), // Ft
          (2, 0.7), // Syl
          (3, 1),   // OR
          (4, 1),   // N
        ),
      )
      ```
    ]
  ],
  [
    #figure(
      caption: [Custom spacing between levels],
      word(
        "(pa.ra)(pa.ra)",
        distance: (
          (0, 0.7),
          (1, 0.9),
          (2, 0.7),
          (3, 1),
          (4, 1),
        ),
      ),
    ) <fig-pwd-space>


  ],
)


== Metrical grid

The function `#met-grid()` allows you to create a metrical grid using $times$ to indicate prominence (e.g., #cite(<zsiga2013sounds>, form: "prose", supplement: "p. 373")). As with all functions in the package, the goal here is to create high-quality output with _minimal effort_, that is to say, with functions that are as intuitive and parsimonious as possible. @fig-grid1 and @fig-grid2 show grids for the word _butterfly_.

#align(center)[
  #grid(
    columns: (auto, auto),
    gutter: 5em,
    [#figure(
        caption: [Input as string],
        kind: image,
        met-grid("bu3.tter1.fly2"),
      ) <fig-grid1>
    ],
    // <- comma here
    [#figure(
        caption: [Input as tuple (IPA-compatible)],
        kind: image,
        met-grid(
          ("b2", 3),
          ("R \\schwar", 1),
          ("flaI", 2),
        ),
      ) <fig-grid2>
    ],
  )
]


#figure(
  gap: 1em,
  caption: [Metrical grids shown in @fig-grid1 and @fig-grid2],
  supplement: "Code",
  kind: "code",
  ```typst
  #met-grid("bu3.tter1.fly2") // Input as string
  #met-grid(("b2", 3), ("R \\schwar", 1), ("flaI", 2)) // Input as tuple
  ```,
) <fig-grid>

By default, tuples are converted to IPA and strings are not. Use `ipa: true` to convert strings as well (e.g., `#met-grid("Si3.t \\h a1", ipa: true)`), or `ipa: false` to keep tuples as typed. Tone letters are converted in both formats, so `#met-grid("ma\\tone{55}2.ma\\tone{35}1")` shows #ipa("ma \\tone{55}") and #ipa("ma \\tone{35}") under the grid. With `ipa: false` and in strings without `ipa: true`, spaces are kept as typed, so write `ma\\tone{55}`, not `ma \\tone{55}` (see @app-tones).




= Autosegmental phonology <sec-auto>

Another key function in #logo is `#autoseg()`, introduced in version 0.3.5. The function allows you to represent either features or tones on a separate tier. More importantly, the function is able to show linking and delinking, floating tones, as well as contour tones. @fig-nasal-spreading demonstrates how `#autoseg()` works in a simple scenario of feature spreading.

#grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  align: (top, top),
  [
    #figure(
      caption: [Code to generate @fig-nasal-spreading],
      supplement: "Code",
      kind: "code",
      ```typst
      #autoseg(
          ("k", "\\ae", "n", "t"),
          features: ("", "", "[+nas]", ""),
          links: ((2, 1),),
          spacing: 1.0,
          arrow: false,
          dash: "dashed", // default
        )
      ```,
    )
  ],
  [
    #figure(
      caption: [Feature spreading],
      [#autoseg(
          ("k", "\\ae", "n", "t"),
          features: ("", "", "[+nas]", ""),
          links: ((2, 1),),
          spacing: 1.0,
          arrow: false,
          dash: "dashed", // default
        )
      ],
    ) <fig-nasal-spreading>
  ],
)

As can be seen in the figure, `#autoseg()` accepts the same inputs as `#ipa()`. Here, inputs are arrays, so each phoneme must be entered individually. This results in more flexibility, as you can add empty spaces, symbols for domain boundaries, etc. The argument `features` works the same way. In this particular case, only one feature is present (in position 2, since we count from zero). That position is aligned with the segment "n": this automatically draws a vertical line linking segment to feature. Indices are key because the argument `links` depends on them. For the spreading to be represented here, `links` is defined as *an array of tuples* `((2,1),)`, hence the commas. Read this as "draw a link from index 2 to index 1". Finally, `spacing` allows you to conveniently set the inter-segmental spacing (lines and links are adjusted accordingly). The argument `arrow` simply asks whether an arrow head should be added to the linking lines (`true` or `false`), and `dash` sets their line style (`"dashed"`, `"dotted"` or `"solid"`). Both apply to every link, but a single link can override them (see @fig-link-styles).

Multiple links are easy to implement. @fig-metaphony shows an example of metaphony in Brazilian Veneto @garcia_guzzo_ijl where two vowels are targeted by the spreading of [+high]. The source of the process is position 6 ("i") and the targets are positions 3 ("e") and 1 ("o"), hence the array `((6,3), (6,1))` in the code. Finally, notice that the argument `gloss` allows for quick annotation.

#grid(
  columns: (1.35fr, 1fr),
  gutter: 1em,
  align: (top, top),
  [
    #figure(
      caption: [Code to generate @fig-metaphony],
      supplement: "Code",
      kind: "code",
      ```typst
      #autoseg(
          ("z", "o", "v", "e", "n", "–", "i"),
          features: ("", "", "", "", "", "", "[+hi]"),
          links: ((6, 3), (6, 1)),
          spacing: 0.5, // better spacing
          arrow: true,
          gloss: [_young_.#smallcaps("pl")],
        )
      ```,
    )
  ],
  [
    #figure(
      caption: [Metaphony in Brazilian Veneto],
      [#autoseg(
          ("z", "o", "v", "e", "n", "–", "i"),
          features: ("", "", "", "", "", "", "[+hi]"),
          links: ((6, 3), (6, 1)),
          spacing: 0.5,
          arrow: true,
          gloss: [_young_.#smallcaps("pl")],
        )
      ],
    ) <fig-metaphony>
  ],
)

Sometimes links in the same representation need different styles. In @fig-link-styles, the coronal place of /n/ is delinked, while [+son] and [#sym.alpha#smallcaps[point]] spread. The delinked line should be solid and have no arrow, but the two spreading lines should be dashed and have arrows. Instead of a tuple, a link can then be a dictionary: `(from: 0, to: 1, arrow: false, dash: "solid")`. Its `arrow` and `dash` override the global arguments for that link only, and any key it leaves out falls back to them. Tuples and dictionaries can be mixed in the same `links` array, and `from` can be `(pos, sub)` for a branching tone, as in a tuple.

#grid(
  columns: (1.2fr, 1fr),
  gutter: 1em,
  align: (top, top),
  [
    #figure(
      caption: [Code to generate @fig-link-styles],
      supplement: "Code",
      kind: "code",
      ```typst
      #autoseg(
          ("@", "n", "#", "k"),
          features: ("[cor]", "[+son]", "",
            [[α#smallcaps[point]]]),
          links: (
            (from: 0, to: 1, arrow: false,
              dash: "solid"),
            (1, 3),
            (3, 1),
          ),
          delinks: ((0, 1),),
          float: (0,),
          arrow: true,
          spacing: 1.3,
        )
      ```,
    )
  ],
  [
    #figure(
      caption: [Different styles for each link],
      [#autoseg(
          ("@", "n", "#", "k"),
          features: ("[cor]", "[+son]", "", [[α#smallcaps[point]]]),
          links: (
            (from: 0, to: 1, arrow: false, dash: "solid"),
            (1, 3),
            (3, 1),
          ),
          delinks: ((0, 1),),
          float: (0,),
          arrow: true,
          spacing: 1.3,
        )
      ],
    ) <fig-link-styles>
  ],
)

== Tones

One of the arguments in `#autoseg()` is `tone` (`true` or `false`). This allows us to "flip" the representation vertically to show tones above the segmental tier. Take a look at @fig-ebe, which shows a case of low tone spreading without delinking in Nupe @zsiga2013sounds. We can easily add multiple instances of the function to represent processes with relatively concise code. Tone labels are plain text (e.g., `H`, `L`), but tone commands are converted, so `features: ("\\tone{5}", "\\tone{1}")` gives Chao letters on the tonal tier (see @app-tones).


#grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  align: (center + horizon, center + horizon),
  [#figure(
      caption: [Code to generate @fig-ebe],
      supplement: "Code",
      kind: "code",

      ```typst
      #autoseg(
        ("e", "b", "e"),
        features: ("L", "", "H"),
        spacing: 0.5,
        tone: true,
        gloss: [],
      )
      #a-r // arrow
      #autoseg(
        ("e", "b", "e"),
        features: ("L", "", "H"),
        links: ((0, 2),),
        spacing: 0.5,
        tone: true,
        gloss: [èbě _pumpkin_],
      )

      ```,
    ) <code-ebe>
  ],
  [
    #figure(
      caption: [Tone spreading],
      [#autoseg(
          ("e", "b", "e"),
          features: ("L", "", "H"),
          spacing: 0.5,
          tone: true,
          gloss: [],
        )
        #a-r
        #autoseg(
          ("e", "b", "e"),
          features: ("L", "", "H"),
          links: ((0, 2),),
          spacing: 0.5,
          // arrow: true,
          tone: true,
          gloss: [èbě _pumpkin_],
        )
      ],
    ) <fig-ebe>
  ],
)

Floating tones can be added with the `float` argument. @fig-float demonstrates how to add such a tone and how to draw a circle around it with the `highlight` argument, which can be used with any tone, of course.

#grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  align: (top, top),
  [
    #figure(
      caption: [Floating tone],
      supplement: "Code",
      kind: "code",
      ```typst
      #autoseg(
            ("i", "@", "N", "k", "a"),
            features: ("H", "", "L", "", "H"),
            highlight: (2,),
            spacing: 1.0,
            tone: true,
            float: (2,),
          )
      ```,
    ) <fig-float>
  ],
  [
    #figure(
      caption: [Floating tone],
      autoseg(
        ("i", "@", "N", "k", "a"),
        features: ("H", "", "L", "", "H"),
        highlight: (2,),
        spacing: 1.0,
        tone: true,
        float: (2,), // L tone at position 2 is floating
      ),
    )

  ],
)

Spreading from a contour tone involves a more complex scenario. In @fig-contour, the vowel in position 2 is linked to two tones. To create this representation, the element in position 2 inside `features` must be itself a tuple with the two tones in question. This will already add the solid lines connecting the vowel to the two tones. The `links` argument then takes care of the dashed line: `(((2, 0), 1),),`. This merely says "look at position 2 and pick the first element there, i.e., `(2,0)`, then draw a dashed line from that element to position 1". Tuples inside tuples are essential here.


#grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  align: (center + horizon, center + horizon),
  [
    #figure(
      caption: [Contour tone],
      supplement: "Code",
      kind: "code",
      ```typst
      #autoseg(
        ("m", "1", "A", "u"),
        features: ("", "", ("H", "L"), ""),
        links: (((2, 0), 1),),
        tone: true,
        highlight: ((2, 0),),
        spacing: 1.0,
        arrow: true,
      ),
      ```,
    )
  ],
  [
    #figure(
      caption: [Contour tone],
      autoseg(
        ("m", "1", "A", "u"),
        features: ("", "", ("H", "L"), ""),
        links: (((2, 0), 1),), // From H (first tone at position 2) to segment 1
        tone: true,
        highlight: ((2, 0),), // Highlight the H tone
        spacing: 1.0,
        arrow: true,
      ),
    ) <fig-contour>

  ],
)

Finally, let's take a look at a three-step process @zsiga2013sounds. In this example, we have three instances of `#autoseg()` (one for each stage in the process). Here, we have delinking and segments that share a tone, which require some branching. Delinking is an essential process to represent, and that's what the argument `delinks` does. If you examine @code-delink, you will notice that the third function specifies `delinks: ((3, 3),)`. This merely states that the link created between position 3 and itself must be delinked. Both `links` and `delinks` work as arrays of tuples.

#figure(
  caption: [OCP effects in Vai @zsiga2013sounds],
  [#autoseg(
      ("m", "u", "s", "u"),
      features: ("", "L", "", "H"),
      tone: true,
      spacing: 0.5, // keep consistent
      baseline: 37%,
      gloss: [_woman_],
    ) +
    #autoseg(
      ("k", "u", "n", "d", "u"),
      features: ("", "H", "", "", ""), // H at position 1, but will be repositioned
      tone: true,
      float: (1,), // Mark H as floating so it doesn't draw vertical stem
      multilinks: ((1, (1, 4)),), // H links to segments at positions 1 and 4
      spacing: 0.5,
      baseline: 37%,
      arrow: false,
      gloss: [_short_],
    ) #a-r
    #autoseg(
      ("m", "u", "s", "u", "–", "k", "u", "n", "d", "u"),
      features: ("", "L", "", "H", "", "", "H", "", "", ""),
      links: ((1, 3),), // link between L and H
      delinks: ((3, 3),),
      arrow: false,
      multilinks: ((6, (6, 9)),), // automatically erases vertical line in position 6
      tone: true,
      baseline: 37%,
      spacing: 0.50,
      gloss: [_short woman_],
    )
  ],
) <fig-woman>

To create a tone that is underlyingly linked to more than one segment, we use the `multilinks` argument. Unsurprisingly, this will require tuples inside tuples once again. For example, the result of the process in question is represented by the third `#autoseg()` in @code-delink. There, we see `multilinks: ((6, (6, 9)),)`, which means "search for position 6 (this is the 'u' in 'kun'), then link that to positions 6 and 9 _at the same time_". The function automatically centers the tone between the two segments in question (it will center the tone regardless of how many segments it is linked to), and it also "erases" the vertical line inserted by the `features` argument.


#figure(
  caption: [Code to generate @fig-woman],
  supplement: "Code",
  kind: "code",
  [
    ```typst
    #autoseg(
          ("m", "u", "s", "u"),
          features: ("", "L", "", "H"),
          tone: true,
          spacing: 0.5, // keep consistent
          baseline: 37%,
          gloss: [_woman_],
        ) +
        #autoseg(
          ("k", "u", "n", "d", "u"),
          features: ("", "H", "", "", ""), // H at position 1, but will be repositioned
          tone: true,
          float: (1,), // Mark H as floating so it doesn't draw vertical stem
          multilinks: ((1, (1, 4)),), // H links to segments at positions 1 and 4
          spacing: 0.5,
          baseline: 37%,
          arrow: false,
          gloss: [_short_],
        ) #a-r
        #autoseg(
          ("m", "u", "s", "u", "–", "k", "u", "n", "d", "u"),
          features: ("", "L", "", "H", "", "", "H", "", "", ""),
          links: ((1, 3),), // Link between L and H
          delinks: ((3, 3),), // Delink line between position 3 and itself
          arrow: false,
          multilinks: ((6, (6, 9)),), // Automatically removes vertical line in position 6
          tone: true,
          baseline: 37%, // Adjust as needed to customize vertical position
          spacing: 0.50,
          gloss: [_short woman_],
        )

    ```
  ],
) <code-delink>

Autosegments are difficult to typeset because there are many degrees of freedom involved, which means functions start to become too convoluted for the benefit they provide (see @sec-multi). There is probably a sweet spot, a point beyond which a function of this type becomes impractical because there are simply too many arguments. `#autoseg()` attempts to be intuitive while covering spreading, delinking, one-to-many and many-to-one relationships, floating tones, and highlights with circles. I believe these cover the vast majority of scenarios with precision and symmetry. The function also provides convenient arguments for horizontal (`spacing`) and vertical (`baseline`) positioning, which can be handy in processes where you may want to adjust the position of the representation relative to an arrow or any other symbols you may want to add outside the function _per se_.


== Prosody with ToBI <sec-tobi>

Adding ToBI labels to strings can be achieved with the function `#int()`. One of its main arguments is `line`, which allows the user to "turn off" the vertical line (e.g., for boundary tones). The examples below are from #cite(form: "prose", <zsiga2013sounds>). By default, the font size of tones is set to `0.8em`.

#grid(
  columns: (2.2fr, 1fr),
  gutter: 1em,
  align: (center + horizon, left + top),
  [
    #figure(
      caption: [ToBI labels],
      supplement: "Code",
      kind: "code",
      ```typst
      You're a we#int("*L")rewolf?#h(2em)#int("H%", line: false)


      I'm a wer#int("*H")ewolf.#h(2em)#int("L%", line: false)
      ```,
    ) <fig-tobi>
  ],
  [
    #set par(first-line-indent: 0em)
    You're a we#int("*L")rewolf?#h(2em)#int("H%", line: false)

    #v(0.8em)

    I'm a wer#int("*H")ewolf.#h(2em)#int("L%", line: false)

  ],
)

In the vast majority of cases, the strings in @fig-tobi will be in numbered examples that can be cross-referenced in the text. To see how `#int()` can work in those scenarios, see @sec-examples. Note that `#int()` is not meant to be used in numbered/unnumbered lists: you should always favour numbered examples instead.


== Multi-tier representations <sec-multi>

Thus far, the functions we've seen are single-purpose: `#syllable()` only creates syllables. The advantage of such an approach is that the function can offer minimal syntax, which makes it easy to use and very user-friendly. The disadvantage is that the user can only produce one type of output. Certain phonological structures, however, have too many degrees of freedom for a single-purpose function to be enough. This is why the function `#multi-tier()` exists: it gives you the freedom to create a wide range of non-linear structures. It is much more flexible, but that comes with more complicated syntax and more arguments, by definition.

Let us look at three use cases. First, let's reproduce a figure from #cite(<booij2012grammar>, form: "prose", supplement: "p. 159") on the interface of phonology and morphology. This is a good scenario to test the function because the figure requires multiple tiers. The figure is shown in @fig-multi0, and the code needed is shown next to @fig-multi1, which also displays the grid to help you see the position of each element. The main argument is `levels`, which should be relatively familiar given the discussion on `#autoseg()` earlier. Think of the function as a big grid where you position elements relative to rows (i.e., levels) and columns.

#figure(
  caption: [Morphology and phonology],
  multi-tier(
    show-grid: false,
    levels: (
      ("", "", "", "", ("Adj", 3.5)),
      ("", "", "", "", ("Adj", 3.5)),
      ("", ("Af", 0.5), "", ("N", 2.5), "Af"),
      ("in", "ter", "na", "tion", "al"),
      ("sigma", "sigma", "sigma", "sigma", "sigma"),
      ("Sigma", "", "Sigma", "", ""),
      ("", "", "omega", "", ""),
    ),
    links: (
      ((0, 4), (2, 1)), // Adj -> Af
      ((1, 4), (2, 3)), // Adj -> N
      ((2, 1), (3, 0)), // Af -> in
      ((2, 3), (3, 2)), // N -> na
      ((5, 0), (4, 1)), // Ft -> Syl
      ((5, 2), (4, 3)), // Ft -> Syl
      ((6, 2), (5, 0)), // PWd -> Ft
      ((6, 2), (4, 4)), // PWd -> Ft
    ),
    scale: 1,
  ),
) <fig-multi0>


#grid(
  columns: (1.5fr, 1fr),
  gutter: 1em,
  align: (center + horizon, center + horizon),
  [
    #figure(
      caption: [Code to create @fig-multi1],
      supplement: "Code",
      kind: "code",
      ```typst
      #multi-tier(
        show-grid: true, // <- To help you see the grid
        levels: (
          ("", "", "", "", ("Adj", 3.5)),
          ("", "", "", "", ("Adj", 3.5)),
          ("", ("Af", 0.5), "", ("N", 2.5), "Af"),
          ("in", "ter", "na", "tion", "al"),
          ("sigma", "sigma", "sigma", "sigma", "sigma"),
          ("Sigma", "", "Sigma", "", ""),
          ("", "", "omega", "", ""),
        ),
        links: (
          ((0, 4), (2, 1)), // Adj -> Af
          ((1, 4), (2, 3)), // Adj -> N
          ((2, 1), (3, 0)), // Af -> in
          ((2, 3), (3, 2)), // N -> na
          ((5, 0), (4, 1)), // Ft -> Syl
          ((5, 2), (4, 3)), // Ft -> Syl
          ((6, 2), (5, 0)), // PWd -> Ft
          ((6, 2), (4, 4)), // PWd -> Ft
        ),
      ),
      ```,
    )
  ],
  [
    #figure(
      caption: [Morphology and phonology],
      multi-tier(
        show-grid: true,
        levels: (
          ("", "", "", "", ("Adj", 3.5)),
          ("", "", "", "", ("Adj", 3.5)),
          ("", ("Af", 0.5), "", ("N", 2.5), "Af"),
          ("in", "ter", "na", "tion", "al"),
          ("sigma", "sigma", "sigma", "sigma", "sigma"),
          ("Sigma", "", "Sigma", "", ""),
          ("", "", "omega", "", ""),
        ),
        links: (
          ((0, 4), (2, 1)), // Adj -> Af
          ((1, 4), (2, 3)), // Adj -> N
          ((2, 1), (3, 0)), // Af -> in
          ((2, 3), (3, 2)), // N -> na
          ((5, 0), (4, 1)), // Ft -> Syl
          ((5, 2), (4, 3)), // Ft -> Syl
          ((6, 2), (5, 0)), // PWd -> Ft
          ((6, 2), (4, 4)), // PWd -> Ft
        ),
        scale: 0.75,
      ),
    ) <fig-multi1>

  ],
)

You can think of `#multi-tier()` as a more powerful version of `#autoseg()`, and you will recognize many common elements between the two. For example, `float` is again an argument here, which allows you to have elements in the representation that are not linked to anything. This is important because `#multi-tier()` automatically links an element (with a single link) to the element on the next level (row). In @fig-multi1, you can comment out the contents of the `links` argument to see what the figure looks like in its bare form. Likewise, `highlight` can also be used if you need to circle a particular element in the representation.

Although the function still supports referencing nodes by their coordinates, as of version `0.5.7`, non-empty labels also receive automatic names in reading order (`adj1`, `adj2`, `sigma3`, etc.). This means that you can avoid coordinates altogether and simply refer to nodes by name. @fig-multi-new repeats @fig-multi1 for convenience. Notice that labels are *case-insensitive* in @code-multi-new: both `sigma` and `Sigma` are assigned names of the form `sigmaX`, where `X` corresponds to the _n_#super[th] occurrence of `sigma` in the code. In practice, this usually makes node references easier to write and read. That said, coordinate references may still be preferable for levels containing IPA-heavy strings or other non-alphanumeric labels, since automatic normalization can make the generated node names less transparent and more dependent on reading order. For example, `/p@lis/` will be normalized to `p-lisX`, which isn't necessarily intuitive. If you want to inspect the exact final names generated by the function, use `show-refs: true`, which prints the usable reference below each eligible node: auto-generated names for string nodes and coordinate fallbacks for content nodes. Auto-labelling only applies to string nodes, not content nodes. In Typst, "this is a string" is a string, whereas [this is content] is content (the key being the square brackets and the absence of quotes). Content is more flexible and can include, for example, math mode. Content nodes therefore do not receive automatic labels; if you need to refer to one, use coordinates instead.

#grid(
  columns: (1.5fr, 1fr),
  gutter: 1em,
  align: (center + horizon, center + horizon),
  [
    #figure(
      caption: [Code to create @fig-multi-new],
      supplement: "Code",
      kind: "code",
      ```typst
      #multi-tier(
        levels: (
          ("", "", "", "", ("Adj", 3.5)),
          ("", "", "", "", ("Adj", 3.5)),
          ("", ("Af", 0.5), "", ("N", 2.5), "Af"),
          ("in", "ter", "na", "tion", "al"),
          ("sigma", "sigma", "sigma", "sigma", "sigma"),
          ("Sigma", "", "Sigma", "", ""),
          ("", "", "omega", "", ""),
        ),
        links: (
          ("adj1", "af1"),
          ("adj2", "n1"),
          ("af1", "in1"),
          ("n1", "na1"),
          ("sigma2", "sigma6"),
          ("sigma4", "sigma7"),
          ("sigma5", "omega1"),
          ("sigma6", "omega1"),
        ),
      ),
      ```,
    ) <code-multi-new>
  ],
  [
    #figure(
      caption: [Morphology and phonology],
      multi-tier(
        levels: (
          ("", "", "", "", ("Adj", 3.5)),
          ("", "", "", "", ("Adj", 3.5)),
          ("", ("Af", 0.5), "", ("N", 2.5), "Af"),
          ("in", "ter", "na", "tion", "al"),
          ("sigma", "sigma", "sigma", "sigma", "sigma"),
          ("Sigma", "", "Sigma", "", ""),
          ("", "", "omega", "", ""),
        ),
        links: (
          ("adj1", "af1"),
          ("adj2", "n1"),
          ("af1", "in1"),
          ("n1", "na1"),
          ("sigma2", "sigma6"),
          ("sigma4", "sigma7"),
          ("sigma5", "omega1"),
          ("sigma6", "omega1"),
        ),
        scale: 0.75,
      ),
    ) <fig-multi-new>

  ],
)

By default, elements are automatically placed on the grid, but you may want to specify a different position. In @fig-multi1, for example, four elements are placed at fractional positions on the grid (both "Adj" at column 3.5, "Af" at 0.5, and "N" at 2.5). This is made possible by defining the position for the element in question as a tuple. Therefore, "N" is specified as `("N", 2.5)`, which places "N" in between "na" and "tion", found in the level below. You can also add a third argument for the vertical position if you ever want to place an element in between levels (not shown here). The argument `levels` will also render numbers as subscripts automatically. Finally, you may have noticed that the function automatically detects Greek letters, so if you add "sigma", it will render as #sigma.#footnote[#logo also provides a list of the most common Greek letters used in phonology, which will always render without italics. See @sec-greek.]

You can use `#multi-tier()` to create a wide range of representations that are not easily generated by single-purpose functions. Structures used in Government Phonology or CV Phonology, for instance, can be easily generated. @fig-multi2 is from #cite(<goad2012sc>, form: "prose", supplement: "p. 355").


#grid(
  columns: (1.5fr, 1fr),
  gutter: 1em,
  align: (center + horizon, center + horizon),
  [
    #figure(
      caption: [Code to create @fig-multi2],
      supplement: "Code",
      kind: "code",
      ```typst
      #multi-tier(
        levels: (
          ("O", "R", "", "O", "R", "O", "R"),
          ("", "N1", "", "", "N2", "", "N3"),
          ("", "x", "x", "x", "x", "x", "x"),
          ("", "", "s", "t", "E", "m", ""),
        ),
        links: (
          ("r2", "x2"),
        ),
        ipa: (3,),
        arrows: (
          ("t1", "s1"),
          ("r2", "r1"),
        ),
        arrow-delinks: (
          (1,)
        ),
        spacing: 1,
      )
      ```,
    )
  ],
  [
    #figure(
      caption: [Government Phonology],
      multi-tier(
        levels: (
          ("O", "R", "", "O", "R", "O", "R"),
          ("", "N1", "", "", "N2", "", "N3"),
          ("", "x", "x", "x", "x", "x", "x"),
          ("", "", "s", "t", "E", "m", ""),
        ),
        links: (
          ("r2", "x2"),
        ),
        ipa: (3,),
        arrows: (
          ("t1", "s1"),
          ("r2", "r1"),
        ),
        arrow-delinks: (
          (1,)
        ),
        spacing: 1,
      ),
    ) <fig-multi2>

  ],
)

As we examine @fig-multi2 and its code, some arguments are worth discussing in more detail. First, `ipa` allows you to specify which level contains IPA symbols that follow the conventions of #logo (@sec-ipa). This makes it easy to add IPA symbols to the representation. Next, the argument `arrows` is responsible for the arrows you see in the figure. Arrows follow right-angle paths, and can be "cut off" with the `arrow-delinks` argument. Finally, `#multi-tier()`, like many other functions discussed here, also allows for sizing adjustments with arguments such as `scale`, `spacing`, `level-spacing`, `stroke-width` (which is used in @fig-multi3 below). As already mentioned, the flexibility offered by the function results in a much richer set of arguments, which in turn require a bit more time to get used to.

Finally, let's reproduce another figure, this time adapted from #cite(<carvalho2017deriving>, form: "prose", supplement: "p. 7"). This representation also shows another argument, `tier-labels`, which is very practical if you ever want to label levels in your representation. @fig-multi3 also shows how to draw a dashed link between two elements, and how to `highlight` a particular element.

#grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  align: (center + horizon, center + horizon),
  [
    #figure(
      caption: [Code to create @fig-multi3],
      supplement: "Code",
      kind: "code",
      ```typst
      #multi-tier(
        levels: (
          ("T", "", "R", ""),
          ("O1", "n1", "O2", "n2"),
          ("x", "", ("x", 2.5), ""),
          ("o", "", ("N", 2.5), ""),
          ("", "", ("V", 2.5), ""),
        ),
        links: (
          ("n21", "x2"),
        ),
        dashed: (
          ("x1", "n1"),
        ),
        level-spacing: 1.2,
        highlight: (
          "o11",
        ),
        spacing: 1,
        stroke-width: 0.7pt,
        tier-labels: (
          (1, "C-plane"),
          (2, "skeleton"),
          (3, "V-plane"),
        ),
        scale: 1,
      )
      ```,
    )
  ],
  [
    #figure(
      caption: [CV phonology],
      multi-tier(
        levels: (
          ("T", "", "R", ""),
          ("O1", "n1", "O2", "n2"),
          ("x", "", ("x", 2.5), ""),
          ("o", "", ("N", 2.5), ""),
          ("", "", ("V", 2.5), ""),
        ),
        links: (
          ("n21", "x2"),
        ),
        dashed: (
          ("x1", "n1"),
        ),
        level-spacing: 1.2,
        highlight: (
          "o11",
        ),
        spacing: 1,
        stroke-width: 0.7pt,
        tier-labels: (
          (1, "C-plane"),
          (2, "skeleton"),
          (3, "V-plane"),
        ),
        scale: 1,
      ),
    ) <fig-multi3>

  ],
)

=== Help with labels

The argument `show-grid` can be helpful for understanding the layout of a representation, so you know exactly where nodes are located. Automatic labelling is also useful, since it results in more minimal code. However, sometimes you may have a lot of nodes, or nodes that involve IPA transcription, which means labels will be normalized differently. As of version `0.5.8`, a new argument makes `#multi-tier()` more efficient: `show-refs`, shown in @fig-multi-refs.

The argument in question provides a more targeted debugging aid. It prints the usable reference for each non-empty node directly on the figure, making it easier to add links without having to infer sources and targets. Since automatic labels are only generated for string nodes, content nodes in @fig-multi-refs fall back to coordinates instead (which, of course, also work for string nodes). You can simply set `show-refs: true` while you complete your `links` and turn it off later.

#grid(
  columns: 1,
  gutter: 1em,
  align: (center + horizon),
  [
    #figure(
      caption: [Code to create @fig-multi-refs],
      supplement: "Code",
      kind: "code",
      ```typst
      #multi-tier(
          show-refs: true,
          levels: (
            ("", "", "", "/p@lis/", "", "", ""),
            ("", "", "", [#smallcaps("gen")\(erator)], "", "", ""),
            ("", ("[p@lis]", 1.5), ("[plis]", 2.5), ("[p \\r lis]", 3.5), ("[lis]", 4.5), ""),
            ("", [#smallcaps("con")\(straints) #h(1em)$arrow$], "", [#smallcaps("eval")\(uation)], "", "", ""),
            ("", "", "", [* [output] *], "", "", ""),
          ),
          links: (
            ((1, 3), "p-lis2"),
            ((1, 3), "plis1"),
            ((1, 3), "lis1"),
            ("p-lis2", (3, 3)),
            ("plis1", (3, 3)),
            ("lis1", (3, 3)),
          ),
          float: (
            (3, 1),
          ),
          ipa: (0, 2),
        )
      ```,
    )
  ],
  [
    #align(center)[
      #figure(
        caption: [Illustration of #ipa("/p@lis/") #a-r #ipa("[p \\r lis]") classical OT],
      )[
        #multi-tier(
          show-refs: true,
          levels: (
            ("", "", "", "/p@lis/", "", "", ""),
            ("", "", "", [#smallcaps("gen")\(erator)], "", "", ""),
            ("", ("[p@lis]", 1.5), ("[plis]", 2.5), ("[p \\r lis]", 3.5), ("[lis]", 4.5), ""),
            ("", [#smallcaps("con")\(straints) #h(1em)$arrow$], "", [#smallcaps("eval")\(uation)], "", "", ""),
            ("", "", "", "[p \\r lis]", "", "", ""),
          ),
          links: (
            ((1, 3), "p-lis2"),
            ((1, 3), "plis1"),
            ((1, 3), "lis1"),
            ("p-lis2", (3, 3)),
            ("plis1", (3, 3)),
            ("lis1", (3, 3)),
          ),
          float: (
            (3, 1),
          ),
          ipa: (0, 2, 4),
        )
      ] <fig-multi-refs>
    ]



  ],
)


= Feature geometry <geometry>

Feature geometry is a natural progression from functions that cover autosegmental phonology and multi-tier representations. It presents some important challenges, including the user interface: as already mentioned, if too many degrees of freedom are available, a function becomes too convoluted, which compromises its use. Below I describe two special functions that are dedicated to feature geometry: `#geom()`, which takes care of any given representation, and `#geom-group()`, designed to represent multiple trees and processes.

== Single trees <geom>

Let us begin by reproducing the full representation for consonants presented in #cite(<Clements1995>, supplement: "p. 292", form: "prose"). If you inspect @code-geom1, you will notice that the arguments of the `#geom()` function are fairly straightforward: if you know what nodes you need to add, you can almost guess what the argument will be called. Note that if you add a node $n$, the function automatically builds any parent node $n-1$ needed. For example, by adding `voice: true`, `laryngeal` is added; and by adding `anterior: true`, `coronal` ([cor]) is also added, so the code in question didn't need to specify `coronal: true`.

#grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  align: (bottom, bottom),
  [
    #figure(
      caption: [Code to create @fig-geom1],
      supplement: "Code",
      kind: "code",
      ```typst
      #geom(
        root: ("±son", "±approx", "-vocoid"),
        spread: true,
        constricted: true,
        nasal: true,
        voice: true,
        labial: true,
        coronal: true, // <- implied
        anterior: true,
        distributed: true,
        dorsal: true,
        continuant: true,
      )
      ```,
    ) <code-geom1>
  ],
  [
    #figure(
      caption: [Consonants],
      geom(
        root: ("±son", "±approx", "-vocoid"),
        spread: true,
        constricted: true,
        nasal: true,
        voice: true,
        labial: true,
        coronal: true,
        anterior: true,
        distributed: true,
        dorsal: true,
        continuant: true,
      ),
    ) <fig-geom1>

  ],
)

#grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  align: (bottom, bottom),
  [
    #figure(
      caption: [Code to create @fig-geom2],
      supplement: "Code",
      kind: "code",
      ```typst
      #geom(
        root: ("+son", "+approx", "+vocoid"),
        spread: true,
        constricted: true,
        nasal: true,
        vplace: true, // <- implied
        labial: true,
        aperture: (true, true, true),
        coronal: true,
        anterior: "-",
        distributed: true,
        dorsal: true,
        continuant: true,
        scale: 0.9,
      )
      ```,
    ) <code-geom2>
  ],
  [
    #figure(
      caption: [Vocoids],
      geom(
        root: ("+son", "+approx", "+vocoid"),
        spread: true,
        constricted: true,
        nasal: true,
        vplace: true, // <- implied
        // labial: true,
        aperture: (true, true, true),
        coronal: true,
        anterior: "-",
        distributed: true,
        dorsal: true,
        continuant: true,
        scale: 0.9,
      ),
    ) <fig-geom2>

  ],
)

Arguments accept both boolean and string values. Thus, `nasal: true` simply adds [nasal], while `nasal: "+"` adds [+nasal]. In general, longer labels are abbreviated in the output, but arguments are never abbreviated, so the `anterior` argument generates [ant] in the actual representation.

@fig-geom2 reproduces the full representation for vocoids, again based on #cite(<Clements1995>, supplement: "p. 292", form: "prose"). The argument `vplace: true` tells the function that place-related arguments should be attached to V-place, not C-place. Alternatively, the argument `vocalic: true` has the same effect, and so does `aperture` (so, technically, `vplace` is redundant in @code-geom2). Finally, notice the `scale` argument, which lets you easily adjust the overall size of your representation. In text larger than 12pt, the whole tree also grows with the text.

Thus far, we have seen that the arguments of `#geom()` are fairly straightforward: if you know what nodes you need, you know how to add them with the function. However, the goal of #logo is to have minimal syntax and be as user-friendly as possible. For that reason, several phonemes come pre-built in `#geom()`: you simply need to use the `ph` argument and give it a phoneme (same conventions used in `#ipa()` discussed in @sec-ipa-trans).#footnote[You can inspect `geom.typ` to see which phonemes are available. The list includes most symbols already available in the `#ipa()` function, including archiphonemes `N` and `T`, as well as placeholders `C` and `V` --- just remember you need `\\` before each one of these. Note that you can use `/a/`, `[a]` or `a` as an argument for `ph`, depending on how you want to print the segment at the top of the representation. Finally, the root matrix always has three values by default, which will often be redundant, but you can easily override it by setting your own matrix with the `root` argument.] You can see some examples in @fig-geom-a -- @fig-geom-d, where you will also note timing units added by default ($times$). You can disable timing units by adding `timing: false`, or you can add morae instead (`timing: mora` or `timing: mu`). The `timing` argument also takes an array for long vowels: `timing: ("x", "x")`.

#align(center)[
  #grid(
    columns: 4,
    align: (bottom),
    gutter: 0em,
    [
      #figure(
        caption: [Low vowel],
        geom(
          ph: "a",
        ),
      ) <fig-geom-a>

      ```typst
      #geom(ph: "a")
      ```
    ],
    [
      #figure(
        caption: [High vowel],
        geom(
          ph: "i:",
        ),
      ) <fig-geom-b>
      ```typst
      #geom(ph: "i:")
      ```
    ],
    [
      #figure(
        caption: [Plosive],
        geom(
          ph: "k",
        ),
      ) <fig-geom-c>
      ```typst
      #geom(ph: "k")
      ```
    ],
    [
      #figure(
        caption: [Affricate],
        geom(
          ph: "tS",
        ),
      ) <fig-geom-d>
      ```typst
      #geom(ph: "tS")
      ```
    ],
  )
]

As you can see, `ph` allows for the most minimal syntax possible, but the function must also ensure that you're not locked to presets. Fortunately, you can easily override any node simply by passing the familiar arguments to the function. For example, let us suppose you want to create the representation for #ipa("/a/") in a language whose inventory only includes #ipa("/a \\s i \\s u/"). That would only require open 1 @Clements1995. Simple: `#geom(ph: "a", aperture: (true,))`. This code overrides the `aperture` argument while keeping all other arguments intact for the preset in question.

== Multiple trees and processes <geom-group>

If we can easily represent feature geometric trees, how can we represent _processes_ across trees? This is what `#geom-group()` does. It allows for multiple trees to be drawn as a "single object", which is important because we want to be able to draw arrows _across_ trees.

Because `#geom-group()` works as a wrapper, you can think of it as a way to "glue" multiple `#geom()` together. As a result, you already know most of the syntax involved. But `#geom-group()` introduces three key arguments: `arrows`, `curved`, and `delinks`. These are all self-explanatory, so let's jump into an example: the spreading of [nasal], shown in @fig-geom3.

#grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  align: (center + bottom, center + bottom),
  [
    #figure(
      caption: [Code to create @fig-geom3],
      supplement: "Code",
      kind: "code",
      ```typst
      #geom-group(
        (ph: "/a/"),
        (ph: "/n/"),
        arrows: (
          (from: "nasal2",
           to: "root1",
           ctrl: (1.1, -1.5)),
           ),
        curved: true, // <- implied
        gap: 1,
      )
      ```,
    ) <code-geom3>
  ],
  [
    #figure(
      caption: [Nasalization example],
      geom-group(
        (ph: "/a/"),
        (ph: "/n/"),
        arrows: (
          (from: "nasal2", to: "root1", ctrl: (1.1, -1.3)),
        ),
        curved: true,
        gap: 1,
      ),
    ) <fig-geom3>

  ],
)

The way `arrows` works is straightforward: you refer to the nodes you want to connect and add a number that corresponds to the tree. In @fig-geom3, the arrow goes from `nasal` in tree 2 (hence `nasal2`) to `root` in tree 1 (hence `root1`). Because the argument `curved` is set to `true`, the arrow will try to avoid any obstacles, but there are too many variables involved, so you will often want to adjust the arrow yourself to make sure you like its position. That's why `ctrl` exists inside `arrow`: you modify the *start* and *end* points of the arrow by providing two numbers. Here, `ctrl` is `1.1` and `-1.5`, which means it starts out going up (north) and arrives at its destination from the south (negative number). In most situations, you won't need `ctrl` because the arrow will curve well enough. But it's essential to be able to adjust it in case you don't like its default position (if `ctrl` is provided, `curved: true` is assumed). Finally, `gap` allows you to specify the gap between the trees (defaults to 1.5).

Let us now turn to another example: metaphony. This is a good moment to discuss another argument in both `#geom()` and `#geom-group()`: `model`. By default, these functions use #cite(<Clements1995>, form: "prose"). But you may not want to assume `aperture` for vowels, for example. If you set `model: sagey`, the function will instead assume the more typical height features @Sagey1986. It should be noted that a lot has been said about what feature geometry should look like, and these functions will not do justice to the long debate in the literature because they introduce too many variables (hence the importance of offering some level of customization to the user). That being said, if you have any suggestions, please open an issue#footnote[There is a good chance presets will have errors, because they were generated in bulk and it's easy to miss something when proofreading feature specifications. If you find any issues, please flag them so that I can fix them as soon as possible.] on the #link("https://github.com/guilhermegarcia/phonokit/issues")[package's repository].

@fig-geom4 shows a typical example of metaphony where #ipa("/e/") #a-r #ipa("[i]") / #blank() C#sub[0] #ipa("–/u/")\#. Suppose that we want three trees, where the second tree is a placeholder for any consonant. Here, we also use the `highlight` argument, which allows the user to dim the representation and only highlight certain nodes. The curve is customized again, but you may want to remove the `ctrl` argument to see how the function automatically curves the arrow.


#align(center)[
  #grid(
    columns: 1,
    gutter: 1em,
    align: (center + bottom, center + bottom),
    [
      #figure(
        caption: [Metaphony using vocalic features in #cite(<Sagey1986>, form: "prose"). `highlight` to focus on process],
        geom-group(
          (ph: "/e/"),
          (ph: "\\C"),
          (ph: "/u/", prefix: "-"),
          arrows: (
            (from: "high3", to: "dorsal1", ctrl: (2.3, -1.5)),
          ),
          delinks: ("high1",),
          highlight: ("high1", "dorsal1", "high3"),
          gap: 1.5,
          model: "sagey",
        ),
      ) <fig-geom4>

    ],
    [
      #figure(
        caption: [Code to create @fig-geom4],
        supplement: "Code",
        kind: "code",
        ```typst
        #geom-group(
          (ph: "/e/"),
          (ph: "\\C"),
          (ph: "/u/", prefix: "-"),
          arrows: (
            (from: "high3", to: "dorsal1", ctrl: (2.3, -1.5)),
          ),
          delinks: ("high1",),
          highlight: ("high1", "dorsal1", "high3"),
          gap: 1.5,
          model: "sagey",
        )
        ```,
      ) <code-geom4>
    ],
  )
]

As can be seen in @code-geom4, the syntax of `#geom-group()` is minimal and intuitive, especially if the phonemes needed are pre-built. You should play around with all the available arguments in the function, and test the arrows (both curved and straight) in different scenarios.

= Optimality theory

Unlike SPE rules, tableaux in optimality theory (OT; #cite(<prince1993optimality>, form: "prose", supplement: "originally circulated in 1993")) are more predictable and constrained. They're also one of the easiest representations to typeset, but if you use #LaTeX they're still time-consuming to create (even though you can find tools online to streamline the task). #logo includes two constraint-related functions, the first of which is `#tableau()`, shown in @fig-tableau1. The function takes six arguments: `input`, `candidates`, `constraints`, `violations`, `winner`, and `dashed-lines`. The accompanying code shown in @fig-tableau1 provides an example of how each argument works. For example, the `violations` argument requires a nested structure. Likewise, `dashed-lines` requires a comma if you want a given column to have a dashed line. If no dashed lines are needed, you can simply specify `dashed-lines: ()`. Both `winner` and `dashed-lines` count from zero, so `winner: 0` selects the first candidate and `dashed-lines: (0,)` dashes the line after the first constraint. These conventions are the same as those presented for autosegmental representations in @sec-auto.



#grid(
  columns: (1.2fr, 1fr),
  gutter: 1em,
  align: (center + horizon, center + horizon),
  [
    #figure(
      caption: [Code to generate @fig-tableau1],
      supplement: "Code",
      kind: "code",
      ```typst
      #tableau(
        input: "/kraTa/",
        candidates: ("kra.Ta", "ka.Ta", "ka.ra.Ta"),
        constraints: ("Max", "Dep", "*Complex"),
        violations: (
          ("", "", "*"),
          ("*!", "", ""),
          ("", "*!", ""),
        ),
        winner: 0, // <- Position of winning cand
        dashed-lines: (0,), // <- Note the comma
        shade: true, // <- true by default
      )
      ```,
    )

  ],
  [
    #figure(
      caption: [A typical OT tableau],
      supplement: "Tableau",
      kind: "tableau",
      tableau(
        input: "/kraTa/",
        candidates: ("[kra.Ta]", "[ka.Ta]", "[ka.ra.Ta]"),
        constraints: ("Max", "Dep", "*Complex"),
        violations: (
          ("", "", "*"),
          ("*!", "", ""),
          ("", "*!", ""),
        ),
        winner: 0,
        dashed-lines: (0,),
        shade: true,
      ),
    ) <fig-tableau1>
  ],
)

One nice feature of `#tableau()` is that the function automatically shades cells once a fatal violation is entered (`!`). Likewise, it adds the "#finger" symbol for the winner, whose position is extracted from the `winner` argument shown in the accompanying code next to @fig-tableau1. Candidates can also be labeled with letters (a., b., c., ...) by setting `letters: true`, as shown in @tab-letters. When letters are used, the ☞ symbol is placed to the left of the winning candidate's letter.

#figure(
  caption: [A tableau with candidate letters],
  supplement: "Tableau",
  kind: "tableau",
  tableau(
    input: "/kraTa/",
    candidates: ("[kra.Ta]", "[ka.Ta]", "[ka.ra.Ta]"),
    constraints: ("Max", "Dep", "*Complex"),
    violations: (
      ("", "", "*"),
      ("*!", "", ""),
      ("", "*!", ""),
    ),
    winner: 0,
    dashed-lines: (0,),
    letters: true,
  ),
) <tab-letters>


Additionally, `#tableau()` supports prosodic structures as candidates.#footnote[This also applies to other constraint-based functions in the package, discussed later in this manual.] You can pass prosodic function calls as content using square brackets, e.g., `[#syllable("mat")]`. This is the recommended approach, since you can then use any of the function's arguments (e.g., `scale` or `coda`). @tab-prosody shows an example with `#word()` candidates. When passing content directly, you control the scale via the function's own `scale` argument (this is key because prosodic structures are often too large for a tableau). @tab-prosody also shows the `gloss` argument in case more information is needed for the input. This argument requires two strings (orthographic form and translation).

Prosodic calls can also be written inside a string candidate, e.g., `"#word('('pra.to)')"`, in which case they are drawn at `prosody-scale` (0.5 by default) and take no other arguments. As of version `0.8.0`, stress marks work in this form too. If a string candidate is ill-formed (e.g., a foot with two stressed syllables, or a syllable without a nucleus), the tableau shows #text(fill: red, weight: "bold")[Ill-formed: see manual] in its place, so that a long warning doesn't stretch the tableau. The same call outside a tableau shows the full warning, which explains the problem (see @sec-prosody).


#figure(
  caption: [A tableau with prosodic representation],
  supplement: "Tableau",
  kind: "tableau",
  tableau(
    input: "/prato/",
    candidates: (
      [#word("('pra.to)", scale: 0.8)],
      [#word("('pa.to)", scale: 0.8)],
    ),
    constraints: ("Faith", "*Complex"),
    violations: (
      ("", "*"),
      ("*!", ""),
    ),
    winner: 0,
    letters: true,
    gloss: ("prato", "plate"),
  ),
) <tab-prosody>

#figure(
  caption: [Code to generate @tab-prosody],
  supplement: "Code",
  kind: "code",
  ```typst
  #tableau(
    input: "prato",
    candidates: (
    // Notice that candidates aren't strings here
      [#word("('pra.to)", scale: 0.8)],
      [#word("('pa.to)", scale: 0.8)],
    ),
    constraints: ("Faith", "*Complex"),
    violations: (
      ("", "*!"),
      ("", ""),
    ),
    winner: 0,
    letters: true,
    gloss: ("prato", "plate"),
  )
  ```,
)



It is often useful to present a ranking using a Hasse diagram. These diagrams can be generated in #logo using the `#hasse()` function. In a nutshell, the function takes tuples with $n$ elements. In the simplest case, $n = 1$, which produces a floating constraint. @hasse-1 shows a basic scenario. The third element in the first tuple indicates the "stratum" in the diagram --- this is especially important in more complex cases, which require better control over the vertical position of different constraints. Optional arguments exist to give the user more flexibility (e.g., `scale` and `node-spacing`).

#grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  align: (center + horizon, center + horizon),
  [
    ```typst
    #hasse(
       (
         ("C1", "C2", 0),
         ("C3",), // floating constraint
       ),
       node-spacing: 2, // optional
       level-spacing: 2, // optional
       scale: 0.9, // optional
     )
    ```
  ],
  [
    #figure(
      caption: [Basic scenario],
      supplement: "Hasse diagram",
      kind: "hasse",
      hasse(
        (
          ("C1", "C2", 0),
          ("C3",), // floating constraint
        ),
        node-spacing: 2,
        level-spacing: 2,
        scale: 0.9, // optional
      ),
    ) <hasse-1>


  ],
)

A more realistic scenario is shown in @hasse-2. Notice that constraint names are automatically rendered in small caps (except features inside square brackets; see figure). 4-element tuples are also possible, in which case the fourth element allows for different line types between two constraints (`"dashed"` or `"dotted"`).

The top level of a diagram occupies position 0, which includes four partial rankings here. The second level (position 1) has two partial rankings in the diagram in question, namely #smallcaps[Max] $>>$ #smallcaps[NoCoda] and #smallcaps[Dep] $>>$ #smallcaps[Constraint]. You may want to play around with this position: change it from 1 to 2 and then to 3 to see how this affects the diagram --- you may need to manually adjust the `node-spacing` accordingly to avoid constraint overlapping.

#grid(
  columns: (1.2fr, 1fr),
  gutter: 1em,
  align: (center + horizon, center + horizon),
  [
    ```typst
    #hasse(
      (
        ("*Complex", "Max", 0),
        ("*Complex", "Dep", 0),
        ("Onset", "Max", 0),
        ("Onset", "Dep", 0),
        ("Max", "NoCoda", 1),
        ("Dep", "Constraint[Feat]", 1, "dotted"),
      ),
      node-spacing: 3,
    )
    ```
  ],
  [
    #figure(
      caption: [Dotted lines and small caps],
      supplement: "Hasse diagram",
      kind: "hasse",
      hasse(
        (
          ("*Complex", "Max", 0),
          ("*Complex", "Dep", 0),
          ("Onset", "Max", 0),
          ("Onset", "Dep", 0),
          ("Max", "NoCoda", 1),
          ("Dep", "Constraint[Feat]", 1, "dotted"),
        ),
        node-spacing: 3,
      ),
    ) <hasse-2>


  ],
)

Finally, let's see a more complex scenario (notice that diagrams are automatically scaled according to their complexity). @hasse-3 is adapted from #cite(<Lamont_2021>, form: "prose").

#grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  align: (center + horizon, center + horizon),
  [
    ```typst
    #hasse(
        (
          ("Ident[F]", "Agree[place]", 0),
          ("Dep", "Agree[vce]", 0),
          ("Dep", "Agree[place]", 0),
          ("Max[nas]", "Ident[place]", 1),
          ("Max[cor]", "Ident[place]", 1),
          ("Max[cor]", "Ident[vce]", 1),
          ("Max[h]", "Ident[vce]", 1),
          ("Agree[place]", "Ident[place]", 1),
          ("Agree[vce]", "Ident[vce]", 1),
          ("Ident[place]", "*[labial]", 2),
          ("Ident[vce]", "*[+voice]", 2),
          ("*[labial]", "Max", 3),
          ("*[+voice]", "Max", 3),
        ),
      )
    ```
  ],
  [
    #figure(
      caption: [Example from #cite(<Lamont_2021>, form: "prose")],
      supplement: "Hasse diagram",
      kind: "hasse",
      hasse(
        (
          ("Ident[F]", "Agree[place]", 0),
          ("Dep", "Agree[vce]", 0),
          ("Dep", "Agree[place]", 0),
          ("Max[nas]", "Ident[place]", 1),
          ("Max[cor]", "Ident[place]", 1),
          ("Max[cor]", "Ident[vce]", 1),
          ("Max[h]", "Ident[vce]", 1),
          ("Agree[place]", "Ident[place]", 1),
          ("Agree[vce]", "Ident[vce]", 1),
          ("Ident[place]", "*[labial]", 2),
          ("Ident[vce]", "*[+voice]", 2),
          ("*[labial]", "Max", 3),
          ("*[+voice]", "Max", 3),
        ),
      ),
    ) <hasse-3>


  ],
)

= Maximum Entropy grammars <sec-maxent>

Last but not least, the package goes one step further and produces a MaxEnt tableau @goldwater2003learning @hayes2008maximum with the function `#maxent()`. @fig-tableau2 illustrates a scenario where the data in @fig-tableau1 are variable, i.e., all candidates in question have a non-zero probability of being observed given a specific input $x$. The column $h_i$ displays the harmony score of each candidate $i$, calculated as the weighted sum of all constraint violations. Next, the column $e^(-h_i)$ provides the unnormalized probability, which is the exponential of the negated harmony score (this has also been called the _MaxEnt score_). Finally, the actual predicted probability is shown in column $P_i$, which is obtained by dividing the unnormalized value of a candidate by $Z(x)$ (the sum of all unnormalized scores). The formal equation for this probability is provided in @maxent-prob.

$ P(y|x) = frac(e^(- sum_(i=1)^n w_i C_i (y, x)), Z(x)) $ <maxent-prob>

The function `#maxent()` calculates $h_i$, $e^(-h_i)$ and $P(y|x)$#footnote[Where $y$ is a given candidate and $x$ is the input.] (shown as $P_i$ in the tableau) automatically given the weights provided. @fig-tableau2 lists the weights for the constraints in use at the top and prints probability bars at the right margin. These can be turned off with `visualize: false` (see @code-maxent), but they are printed by default as this can help students quickly visualize probabilities when many candidates are evaluated.

#figure(
  caption: [A MaxEnt tableau ordered by $P_i$ with `sort: true`],
  supplement: "Tableau",
  kind: "Tableau",
  maxent(
    input: "/kraTa/",
    candidates: ("[kra.Ta]", "[ka.Ta]", "[ka.ra.Ta]"),
    constraints: ("Max", "Dep", "*Complex"),
    weights: (2.5, 1.8, 1),
    violations: (
      (0, 0, 1),
      (1, 0, 0),
      (0, 1, 0),
    ),
    visualize: true, // Show probability bars (default)
    sort: true,
    letters: true,
  ),
) <fig-tableau2>


In @code-maxent, you can see all the necessary arguments for the function `#maxent()`. Like the function `#tableau()` discussed above, the `violations` argument in `#maxent()` requires a nested structure. Everything else is self-explanatory. As expected, the rows and columns will expand as needed for both constraint-based functions.

#figure(
  caption: [Code to generate a MaxEnt tableau],
  supplement: "Code",
  kind: "code",
  ```typst
  #maxent(
    input: "/kraTa/",
    candidates: ("[kra.Ta]", "[ka.Ta]", "[ka.ra.Ta]"),
    constraints: ("Max", "Dep", "*Complex"),
    weights: (2.5, 1.8, 0.5),
    violations: (
      (0, 0, 1),
      (1, 0, 0),
      (0, 1, 0),
    ),
    visualize: true, // Show probability bars (default)
    sort: true, // Sort candidates from most to least probable
    letters: true // Assigned after sorting when sort: true
  )
  ```,
) <code-maxent>

#logo also has functions for harmonic grammars (`#hg()`) and noisy harmonic grammars (`#nhg()`). These functions are very similar to `#maxent()`, so their syntax will be familiar. The Noisy Harmonic Grammar function derives probabilities by simulating a number of evaluations (by default, 1000) given the constraints and violations provided by the user. It is possible to change the number of simulations and to omit the noise column from the tableau. The noise displayed is extracted from an additional simulation, so it is shown for illustrative purposes. For the most part, the functions discussed in this section are based on conventions in the literature, e.g., #cite(<flemming2021comparing>, form: "prose").

#v(1em)
#important(title: "Important.")[
  `#hg()` and `#nhg()` follow the convention in which violations are *negative* numbers and the candidate with the *highest* harmony wins. This differs from `#maxent()`, where violations are positive counts penalizing each candidate ($P^* = e^(-h)$). If you reuse a `violations` array from `#maxent()` in `#hg()` or `#nhg()`, negate the values first --- otherwise the harmony scores (and, in `#nhg()`, the simulated probabilities) will be inverted.
]

#figure(
  caption: [Code to generate an HG tableau (note the negative violations)],
  supplement: "Code",
  kind: "code",
  ```typst
  #hg(
    input: "/kraTa/",
    candidates: ("[kra.Ta]", "[ka.Ta]", "[ka.ra.Ta]"),
    constraints: ("Max", "Dep", "*Complex"),
    weights: (2.5, 1.8, 1),
    violations: (
      (0, 0, -1),
      (-1, 0, 0),
      (0, -1, 0),
    ),
  )
  ```,
) <code-hg>


= Numbered examples <sec-examples>

One important feature in any phonology paper is an environment for numbered examples. We could simply use the excellent `eggs` package for Typst @eggs, which does a great job for syntax examples. In phonology, however, we sometimes want examples to have arrows to show a process, and this creates an alignment issue when we have multiple instances in a single example or in multiple examples throughout. #logo has a function to deal with that: `#ex()`.

#v(2em)
#important(title: "Important.")[
  To use this function, add this line after importing the package: `#show: ex-rules`
]

The simplest use of `#ex()` is to wrap content directly. The example number is generated automatically. Use `&` to separate columns, just like in LaTeX tables. The number of columns is inferred from the number of `&` separators in each row.

#align(center)[
  #grid(
    columns: 1,
    gutter: 1em,
    align: (center + horizon, center + horizon),
    [
      #figure(
        supplement: "Code",
        kind: "code",
        caption: [Single-item numbered example],
        ```typst
        #ex[#ipa("/anba/") & #a-r & #ipa("[amba]")] <phon-single>
        ```,
      ) <code-single-ex>
    ],
  )
]

#ex[#ipa("/anba/") & #a-r & #ipa("[amba]")] <phon-single>

For sub-examples, use the list syntax (`-`). Each item is automatically lettered (`a.`, `b.`, etc.). The `labels` argument allows individual sub-examples to be referenced, as in @ex-anba and @ex-anka. The example as a whole can also be referenced, as in @phon-ex.

#align(center)[
  #grid(
    columns: 1,
    gutter: 1em,
    [
      #align(center)[
        #figure(
          supplement: "Code",
          kind: "code",
          caption: [Numbered example with sub-examples],
          ```typst
          #ex(caption: "A phonology example", labels: (<ex-anba>, <ex-anka>),
            columns: (5em, 2em, 5em))[
            - #ipa("/anba/") & #a-r & #ipa("[amba]")
            - #ipa("/anka/") & #a-r & #ipa("[aNka]")
          ] <phon-ex>
          ```,
        ) <code-example>
      ]
    ],
  )
]

#ex(caption: "A phonology example", labels: (<ex-anba>, <ex-anka>), columns: (5em, 2em, 5em))[
  - #ipa("/anba/") & #a-r & #ipa("[amba]")
  - #ipa("/anka/") & #a-r & #ipa("[aNka]")
] <phon-ex>

Without `labels`, sub-examples are simply not referenceable individually --- only the example as a whole can be labeled and referenced. The `columns` argument is optional and specifies the width of each data column (the number and letter columns are always `2em`). If `columns` is omitted, all data columns default to `auto` width. Using explicit widths guarantees perfect alignment across different examples, as can be seen in @phon-ex2 and @phon-ex3.

#ex(caption: "Another phonology example", labels: (<ex-inbi>, <ex-inki>), columns: (7em, 4em, 7em))[
  - #ipa("/inbi/") & #a-r & #ipa("[imbi]")
  - #ipa("/inki/") & #a-r & #ipa("[iNki]")
] <phon-ex2>

#ex(caption: "Yet another phonology example", labels: (<ex-inbinbi>, <ex-inkinki>), columns: (7em, 4em, 7em))[
  - #ipa("/inbinbi/") & #a-r & #ipa("[imbimbi]")
  - #ipa("/inkinki/") & #a-r & #ipa("[iNkiNki]")
] <phon-ex3>

Let us now see how strings with ToBI (@sec-tobi) can be used in numbered examples. The `title` argument (optional) places a title on the same line as the example number, with the sub-examples below. As usual, you can refer to @ex-tobi1 and @ex-tobi2.

#grid(
  columns: 1,
  gutter: 1em,
  align: (center + horizon, center + horizon),
  [
    #figure(
      supplement: "Code",
      kind: "code",
      caption: [Numbered example with ToBI and `title`],
      ```typst
        #ex(
          caption: "Some ToBI examples",
          title: [Autosegmental transcription of
            intonation in English @zsiga2013sounds],
          labels: (<ex-tobi1>, <ex-tobi2>),
        )[
          - You're a we#int("*L")rewolf?
            #h(1em)#int("H%", line: false)
          - I'm a wer#int("*H")ewolf.
            #h(1em)#int("L%", line: false)
        ] <tobi-ex>
      ```,
    ) <code-tobi>
  ],
  [
    #ex(
      caption: "Some ToBI examples",
      title: [Autosegmental transcription of intonation in English @zsiga2013sounds],
      labels: (<ex-tobi1>, <ex-tobi2>),
    )[
      - You're a we#int("*L")rewolf?#h(1em)#int("H%", line: false)
      - I'm a wer#int("*H")ewolf.#h(1em)#int("L%", line: false)
    ] <tobi-ex>
  ],
)

You will notice that `caption` is one of the arguments in `#ex()`. This is not a typical caption (nothing is printed), since this is an example after all. Instead, this caption is there in the (unlikely) event we wish to create a table of contents _only for examples_ using the `#outline()` function.#footnote[While it is not very common to have such tables, `#ex()` gives you the possibility. If you want to exclude a given example from the outline, do not use the `caption` argument.] The outline below shows what the examples would look like in a table of contents --- see @code-outline.

#outline(
  title: [List of Examples],
  target: figure.where(kind: "linguistic-example"),
)


#figure(
  caption: [Creating a table of examples using `#outline()`],
  supplement: "Code",
  kind: "code",
  ```typst
  #outline(
    title: [List of Examples],
    target: figure.where(kind: "linguistic-example"),
  )
  ```,
) <code-outline>

*A note on figure spacing.* If your document uses a custom `#show figure` rule to add vertical spacing around figures, you may notice misalignment in sub-example labels. This happens because `#subex-label()` uses figures internally, and added spacing will disrupt table cell alignment. To fix this, exclude `linguistic-subexample` from your spacing rule. The present document, for example, does have a rule to add `1em` vertical spacing before and after each figure. To protect `#ex()` from that custom spacing, the preamble should have something along the lines of @code-align.

#figure(
  caption: [Excluding linguistic examples from custom figure spacing specifications],
  supplement: "Code",
  kind: "code",

  ```typst
  #show figure: it => {
    if it.kind == "linguistic-subexample" {
      it
    } else {
      v(1em)
      it
      v(1em)
    }
  }
  ```,
) <code-align>

= Final remarks

#logo is a _very_ young project (December 2025). As stated above, its main goal is to quickly generate structures that are frequently used by phonologists when typesetting documents for teaching and research. This means that functions must be *intuitive* --- but an intuitive interface cannot sacrifice typographical quality. I hope to have shown that this goal is possible. The package will certainly improve as people start using it in a wider range of scenarios than those presented in this vignette, which represent for the most part the contexts I need myself when preparing documents.

Typst is still in its infancy, and I believe most linguists do not know about it yet (as of January 2026). But as the language expands into linguistics, there is _a lot_ of potential for significant advances in our workflows (both in research and teaching). I hope this package will make document preparation quicker and more enjoyable to the phonologists out there.



#pagebreak()
#bibliography("references.bib", title: "References", style: "apa")
#pagebreak()


#set page(flipped: true)
#heading(numbering: none, outlined: true)[Appendix]
#counter(heading).update(0)
#set heading(numbering: "A.1.", outlined: false)


= IPA symbol reference <sec-ipa>

#figure(
  caption: [IPA Reference Guide (*only main symbols shown*)],
  text(size: 8.2pt, table(
    columns: 16,
    inset: 4.2pt,
    align: (right, left) * 8,
    stroke: 0.5pt + luma(200),
    fill: (x, _) => if calc.even(x) { rgb("#f0f0f0") } else { none },
    // table.header(
    //   [*In*],
    //   [*Out*],
    //   [*In*],
    //   [*Out*],
    //   [*In*],
    //   [*Out*],
    //   [*In*],
    //   [*Out*],
    //   [*In*],
    //   [*Out*],
    //   [*In*],
    //   [*Out*],
    //   [*In*],
    //   [*Out*],
    //   [*In*],
    //   [*Out*],
    // ),
    table.hline(stroke: 0.5pt),
    // --- PLOSIVES ---
    table.cell(colspan: 16, align: center)[*_Plosives_*],
    raw("p"),
    ipa("p"),
    raw("b"),
    ipa("b"),
    raw("t"),
    ipa("t"),
    raw("d"),
    ipa("d"),
    raw("\\\:t"),
    ipa("\\:t"),
    raw("\\\:d"),
    ipa("\\:d"),
    raw("c"),
    ipa("c"),
    raw("\\\barredj"),
    ipa("\\barredj"),
    raw("k"),
    ipa("k"),
    raw("g"),
    ipa("g"),
    raw("q"),
    ipa("q"),
    raw("\\\;G"),
    ipa("\\;G"),
    raw("?"),
    ipa("?"),
    raw("\\\\barredP"),
    ipa("\\barredP"),
    table.cell(colspan: 4)[],
    // --- FRICATIVES ---
    table.cell(colspan: 16, align: center)[*_Fricatives_*],
    raw("F"),
    ipa("F"),
    raw("B"),
    ipa("B"),
    raw("f"),
    ipa("f"),
    raw("v"),
    ipa("v"),
    raw("T"),
    ipa("T"),
    raw("D"),
    ipa("D"),
    raw("s"),
    ipa("s"),
    raw("z"),
    ipa("z"),
    raw("S"),
    ipa("S"),
    raw("Z"),
    ipa("Z"),
    raw("\\\:s"),
    ipa("\\:s"),
    raw("\\\:z"),
    ipa("\\:z"),
    raw("C"),
    ipa("C"),
    raw("J"),
    ipa("J"),
    raw("x"),
    ipa("x"),
    raw("G"),
    ipa("G"),
    raw("X"),
    ipa("X"),
    raw("K"),
    ipa("K"),
    raw("\\\\barredh"),
    ipa("\\barredh"),
    raw("Q"),
    ipa("Q"),
    raw("h"),
    ipa("h"),
    raw("H"),
    ipa("H"),
    raw("\\\;H"),
    ipa("\\;H"),
    raw("\\\\barrevglotstop"),
    ipa("\\barrevglotstop"),
    raw("\\\\textbeltl"),
    ipa("\\textbeltl"),
    raw("\\\l3"),
    ipa("\\l3"),
    raw("\\\*w"),
    ipa("\\*w"),
    raw("\\\\texththeng"),
    ipa("\\texththeng"),
    raw("\\\\textctc"),
    ipa("\\textctc"),
    raw("\\\\textctz"),
    ipa("\\textctz"),
    table.cell(colspan: 4)[],
    // --- NASALS ---
    table.cell(colspan: 16, align: center)[*_Nasals_*],
    raw("m"),
    ipa("m"),
    raw("M"),
    ipa("M"),
    raw("n"),
    ipa("n"),
    raw("\\\:n"),
    ipa("\\:n"),
    raw("\\\\nh"),
    ipa("\\nh"),
    raw("N"),
    ipa("N"),
    raw("\\\;N"),
    ipa("\\;N"),
    table.cell(colspan: 2)[],
    // --- APPROXIMANTS & TRILLS ---
    table.cell(colspan: 16, align: center)[_*Approximants & trills*_],
    raw("V"),
    ipa("V"),
    raw("\\\*r"),
    ipa("\\*r"),
    raw("j"),
    ipa("j"),
    raw("\\\darkl"),
    ipa("\\darkl"),
    raw("l"),
    ipa("l"),
    raw("L"),
    ipa("L"),
    raw("\\\:l"),
    ipa("\\:l"),
    raw("\\\;L"),
    ipa("\\;L"),
    raw("r"),
    ipa("r"),
    raw("R"),
    ipa("R"),
    raw("\\\:r"),
    ipa("\\:r"),
    raw("\\\;R"),
    ipa("\\;R"),
    raw("\\\\mw"),
    ipa("\\mw"),
    raw("\\\;B"),
    ipa("\\;B"),
    raw("\\\:R"),
    ipa("\\:R"),
    raw("\\\\turnlonglegr"),
    ipa("\\turnlonglegr"),
    raw("4"),
    ipa("4"),
    table.cell(colspan: 14)[],
    // --- CLICKS & IMPLOSIVES ---
    table.cell(colspan: 16, align: center)[_*Clicks & implosives*_],
    raw("\\\\!o"),
    ipa("\\!o"),
    raw("\\\\doublebarpipe"),
    ipa("\\doublebarpipe"),
    raw("||"),
    ipa("||"),
    raw("\\\\!b"),
    ipa("\\!b"),
    raw("\\\\!d"),
    ipa("\\!d"),
    raw("\\\\!j"),
    ipa("\\!j"),
    raw("\\\\!g"),
    ipa("\\!g"),
    raw("\\\\!G"),
    ipa("\\!G"),
    raw("\\\\textpipe"),
    ipa("\\textpipe"),
    raw("!"),
    ipa("!"),
    table.cell(colspan: 12)[],
    // --- VOWELS ---
    table.cell(colspan: 16, align: center)[*_Vowels_*],
    raw("i"),
    ipa("i"),
    raw("I"),
    ipa("I"),
    raw("y"),
    ipa("y"),
    raw("Y"),
    ipa("Y"),
    raw("1"),
    ipa("1"),
    raw("0"),
    ipa("0"),
    raw("W"),
    ipa("W"),
    raw("u"),
    ipa("u"),
    raw("U"),
    ipa("U"),
    raw("e"),
    ipa("e"),
    raw("\\\o"),
    ipa("\\o"),
    raw("9"),
    ipa("9"),
    raw("8"),
    ipa("8"),
    raw("7"),
    ipa("7"),
    raw("o"),
    ipa("o"),
    raw("@"),
    ipa("@"),
    raw("E"),
    ipa("E"),
    raw("\\\oe"),
    ipa("\\oe"),
    raw("3"),
    ipa("3"),
    raw("2"),
    ipa("2"),
    raw("O"),
    ipa("O"),
    raw("\\\ae"),
    ipa("\\ae"),
    raw("\\\OE"),
    ipa("\\OE"),
    raw("a"),
    ipa("a"),
    raw("5"),
    ipa("5"),
    raw("A"),
    ipa("A"),
    raw("6"),
    ipa("6"),
    raw("\\\schwar"),
    ipa("\\schwar"),
    raw("\\\epsilonr"),
    ipa("\\epsilonr"),
    raw("\\\\closeepsilon"),
    ipa("\\closeepsilon"),
    raw("\\\\apicals"),
    ipa("\\apicals"),
    raw("\\\\apicalr"),
    ipa("\\apicalr"),
    // --- DIACRITICS & STRESS ---
    table.cell(colspan: 16, align: center)[_*Diacritics, suprasegmentals, archiphonemes*_],
    raw("'ta"),
    ipa("'ta"),
    raw(",ta"),
    ipa(",ta"),
    raw("u:"),
    ipa("u:"),
    raw("u;"),
    ipa("u;"),
    raw("\\\~ a"),
    ipa("\\~ a"),
    raw("\\\\r i"),
    ipa("\\r i"),
    raw("\\\v n"),
    ipa("\\v n"),
    raw("t \\\h"),
    ipa("t \\h"),
    raw("p \\\*"),
    ipa("p \\*"),
    raw("\\\\t ts"),
    ipa("\\t ts"),
    raw("k \\\labial"),
    ipa("k \\labial"),
    raw("p \\\velar"),
    ipa("p \\velar"),
    raw("t \\\palatal"),
    ipa("t \\palatal"),
    raw("\\\dental t"),
    ipa("\\dental t"),
    raw("\\\C"),
    ipa("\\C"),
    raw("\\\V"),
    ipa("\\V"),
    raw("\\\N"),
    ipa("\\N"),
  )),
)

#pagebreak()

#figure(
  caption: [Tone letters: levels 5 (highest) to 1 (lowest), then sample contours. Dotted letters are not part of the IPA. Tone accents go before the vowel.],
  text(size: 9pt, table(
    columns: 16,
    inset: 4.6pt,
    align: (right, left) * 8,
    stroke: 0.5pt + luma(200),
    fill: (x, _) => if calc.even(x) { rgb("#f0f0f0") } else { none },
    table.cell(colspan: 16, align: center)[_*Right-stem tone letters*_],
    raw("\\\\tone{5}"),
    ipa("\\tone{5}"),
    raw("\\\\tone{4}"),
    ipa("\\tone{4}"),
    raw("\\\\tone{3}"),
    ipa("\\tone{3}"),
    raw("\\\\tone{2}"),
    ipa("\\tone{2}"),
    raw("\\\\tone{1}"),
    ipa("\\tone{1}"),
    raw("\\\\tone{35}"),
    ipa("\\tone{35}"),
    raw("\\\\tone{51}"),
    ipa("\\tone{51}"),
    raw("\\\\tone{214}"),
    ipa("\\tone{214}"),
    table.cell(colspan: 16, align: center)[_*Left-stem tone letters*_],
    raw("\\\\ltone{5}"),
    ipa("\\ltone{5}"),
    raw("\\\\ltone{4}"),
    ipa("\\ltone{4}"),
    raw("\\\\ltone{3}"),
    ipa("\\ltone{3}"),
    raw("\\\\ltone{2}"),
    ipa("\\ltone{2}"),
    raw("\\\\ltone{1}"),
    ipa("\\ltone{1}"),
    raw("\\\\ltone{35}"),
    ipa("\\ltone{35}"),
    raw("\\\\ltone{51}"),
    ipa("\\ltone{51}"),
    raw("\\\\ltone{214}"),
    ipa("\\ltone{214}"),
    table.cell(colspan: 16, align: center)[_*Dotted (neutral) tone letters*_],
    raw("\\\\ntone{5}"),
    ipa("\\ntone{5}"),
    raw("\\\\ntone{4}"),
    ipa("\\ntone{4}"),
    raw("\\\\ntone{3}"),
    ipa("\\ntone{3}"),
    raw("\\\\ntone{2}"),
    ipa("\\ntone{2}"),
    raw("\\\\ntone{1}"),
    ipa("\\ntone{1}"),
    raw("\\\\ntone{35}"),
    ipa("\\ntone{35}"),
    raw("\\\\ntone{51}"),
    ipa("\\ntone{51}"),
    raw("\\\\ntone{214}"),
    ipa("\\ntone{214}"),
    table.cell(colspan: 16, align: center)[_*Dotted (neutral) left-stem tone letters*_],
    raw("\\\\nltone{5}"),
    ipa("\\nltone{5}"),
    raw("\\\\nltone{4}"),
    ipa("\\nltone{4}"),
    raw("\\\\nltone{3}"),
    ipa("\\nltone{3}"),
    raw("\\\\nltone{2}"),
    ipa("\\nltone{2}"),
    raw("\\\\nltone{1}"),
    ipa("\\nltone{1}"),
    raw("\\\\nltone{35}"),
    ipa("\\nltone{35}"),
    raw("\\\\nltone{51}"),
    ipa("\\nltone{51}"),
    raw("\\\\nltone{214}"),
    ipa("\\nltone{214}"),
    table.cell(colspan: 16, align: center)[_*Tone accents*_],
    raw("\\\\' a"),
    ipa("\\' a"),
    raw("\\\\` a"),
    ipa("\\` a"),
    raw("\\\\= a"),
    ipa("\\= a"),
    raw("\\\\^ a"),
    ipa("\\^ a"),
    raw("\\\\falling a"),
    ipa("\\falling a"),
    raw("\\\\rising a"),
    ipa("\\rising a"),
    raw("\\\\doubleacute a"),
    ipa("\\doubleacute a"),
    raw("\\\\doublegrave a"),
    ipa("\\doublegrave a"),
  )),
) <tab-tones>

// #show raw.where(block: false): it => {
//   let content = if it.lang == none and it.text.starts-with("#") {
//     raw(it.text, lang: "typ")
//   } else {
//     it
//   }
//   let size = if it.text.starts-with("#") { 1.1em } else { 1em }
//   box(
//     fill: rgb("#f0f0f0"),
//     inset: (x: 3pt, y: 0pt),
//     outset: (y: 4pt),
//     radius: 3pt,
//     text(font: "Berkeley Mono", size: 1em, fill: rgb("#c7254e"), content),
//   )
// }
//

#set page(flipped: false)

= Tones <app-tones>

As of version `0.8.0`, #logo supports tones, both as Chao tone letters @Chao1930 and as accents over vowels. This appendix brings together what is spread across the manual: how to type tones, and what each function does with them. All available tone letters are listed in @tab-tones.

== Tone letters

Tone letters are typed with `\\tone{}`, which takes pitch levels as digits from 1 (lowest) to 5 (highest): `#ipa("ma \\tone{51}")` gives #ipa("ma \\tone{51}"). A contour can have any number of levels (e.g., `\\tone{214}`, `\\tone{5353}`). Left-stem letters come from `\\ltone{}` (#ipa("\\ltone{15}")). In Chao's original system, the side of the stem was meaningful: a curve to the left of the stem stood for a toneme, and the same curve to its right for the tone's phonetic value #cite(<Chao1930>, supplement: "p. 25"). Today, left-stem letters are often used for tones that result from sandhi. The dotted letters from `\\ntone{}` and `\\nltone{}` (#ipa("\\ntone{2}"), #ipa("\\nltone{2}")) are not part of the IPA, but some transcribers use them for neutral tone. Any digit other than 1--5 gives an error.

Each command is one tone. Two commands in a row are shown as two tones, with or without a space between them, while a single command is always one contour:

#align(
  center,
)[`\\tone{214}\\tone{214}` gives #ipa("\\tone{214}\\tone{214}") #h(3em) `\\tone{214214}` gives #ipa("\\tone{214214}")]

The first case is what you want in a constraint name such as `*\\tone{214}\\tone{214}`, which penalizes two third tones in a row in Mandarin. Tone letters can also be typed directly (e.g., `#ipa("ma˥˩")`), in which case a sequence of letters is read as one contour.

Contours are drawn by the font. SIL fonts such as Charis, the default font in #logo, join a sequence of tone letters into a single glyph. Other fonts may print the letters one by one (see @sec-font).

== Tone accents

Tones can also be marked with accents. Accented vowels can be typed directly (`#ipa("tá tà")`), and this works with shortcuts too: `É` gives #ipa("É"), and `Ó` gives #ipa("Ó"). The alternative is to use one of the commands in @tab-accents, which go before the vowel, like `\\~`. Commands can be combined with other diacritics on the same symbol: #raw("\\\\` \\\\v m") gives #ipa("\\` \\v m"), a syllabic nasal with a low tone. TIPA uses `\\H` for the double acute, but in #logo `\\H` is an archiphoneme (@sec-ipa), so the extra tones use `\\doubleacute` and `\\doublegrave` instead. As in the IPA, the accents are not iconic: the acute means high even though it looks like a rise, and rising and falling tones have marks of their own, as in #ipa("\\rising e") and #ipa("\\^ e") #cite(<ipa1999handbook>, supplement: "p. 14").

#figure(
  caption: [Tone accents (the vowel follows the command)],
  table(
    columns: 3,
    align: (left, center, left),
    stroke: 0.5pt + luma(200),
    table.header([*Command*], [*Output*], [*Tone*]),
    [`\\'`], ipa("\\' a"), [high],
    [#raw("\\\\`")], ipa("\\` a"), [low],
    [`\\=`], ipa("\\= a"), [mid],
    [`\\falling` or `\\^`], ipa("\\falling a"), [falling],
    [`\\rising`], ipa("\\rising a"), [rising],
    [`\\doubleacute`], ipa("\\doubleacute a"), [extra high],
    [`\\doublegrave` or `\\textdoublegrave`], ipa("\\doublegrave a"), [extra low],
  ),
) <tab-accents>

== Apical vowels

Descriptions of Chinese languages often use the sinological apical vowels #ipa("\\apicals") and #ipa("\\apicalr"), as in Mandarin #ipa("[s \\apicals \\tone{51}]") and #ipa("[ \\:s \\apicalr \\tone{51}]"). They are not part of the IPA, and they don't appear in the symbol tables of the IPA Handbook, which also list withdrawn symbols and some that are not IPA usage #cite(<ipa1999handbook>, supplement: "pp. 161–185"). Not every analysis uses them, either: #cite(<duanmu2007phonology>, form: "prose", supplement: "pp. 34–35"), for example, treats these sounds as syllabic consonants, #ipa("[s \\v z]") and #ipa("[ \\:s \\v \\:z ]"), which can be typed with `\\v` (@sec-ipa). #ipa("\\apicals") is typed with `\\apicals` or `\\textlhtlongi`, and #ipa("\\apicalr") with `\\apicalr` or `\\textrhtlongi`. TIPA only has `\\textlhtlongi`; `\\textrhtlongi` follows the same pattern. Both vowels are nuclei in prosodic representations, but `#vowels()` doesn't plot them, since they have no agreed position in the vowel space.

== Tones across functions

@tab-tone-functions shows what each function does with tones. In prosodic representations, tone letters are shown as a subscript on #sym.sigma, since Chao letters describe the syllable as a whole (@fig-word-tone).

#figure(
  caption: [Tones in each function],
  text(size: 9pt, table(
    columns: (auto, 1fr),
    align: left,
    stroke: 0.5pt + luma(200),
    table.header([*Function*], [*Tones*]),
    [`#ipa()`], [Shown as typed.],
    [`#syllable()` \ `#mora()` \ `#foot()` \ `#foot-mora()` \ `#word()` \ `#word-mora()`],
    [Tone letters are a subscript on #sym.sigma, wherever they were typed in the syllable. They are never segments, so they don't project moras or block geminates. Accented vowels are nuclei.],

    [`#tableau()` \ `#maxent()` \ `#hg()` \ `#nhg()`],
    [Allowed in inputs, candidates and constraint names. `\\^` is the falling tone, while `^{...}` is a superscript.],

    [`#met-grid()`], [Tone commands are converted in both formats, even with `ipa: false`.],
    [`#autoseg()`],
    [Tone commands in `features` give Chao letters on the tonal tier. Other labels, such as `H` and `L`, are shown as typed.],

    [`#sonority()`],
    [Tone letters go on the sonority peak of their syllable (e.g., #ipa("a \\tone{51}")), which keeps its value. Accented vowels have the sonority of their base vowel.],

    [`#geom()` \ `#geom-group()`],
    [The tone is ignored when loading a preset but kept in the label: `ph: "a \\tone{5}"` loads the preset for #ipa("a").],

    [`#vowels()` \ `#consonants()` \ `#feat-matrix()`], [Tones are not accepted, since tone letters are not segments.],
  )),
) <tab-tone-functions>

#figure(
  caption: [`#word("('ma \\tone{55}.ma \\tone{35}).ma \\tone{214}")`],
  word("('ma \\tone{55}.ma \\tone{35}).ma \\tone{214}", scale: 0.9),
) <fig-word-tone>

#pagebreak()

= Symbols in prosodic representations <sec-symbols>

As of version `0.3.7`, users can decide which symbols are used for prosodic words, feet, syllables and moras. This is accomplished by the argument `symbol`, which requires an array. For consistency, the default symbols are Greek letters: #sym.omega, #sym.Sigma, #sym.sigma, #sym.mu.


#grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  align: (left + horizon, top),
  [
    For *prosodic words*, the `symbol` array has 3 positions (or 4 for prosodic words using moras). The user can replace the numbers in the code with the symbols/strings of their choice.
    ```typst
    #word("@.( \\t dZ En).d@",
      symbol: ("1", "2", "3"))
    ```
  ],
  [
    #figure(
      caption: [Array for prosodic symbols],
      word("@.( \\t dZ En).d@", symbol: ("1", "2", "3"), scale: 0.7),
    )
  ],
) <fig-symbol1>

#grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  align: (left + horizon, top),
  [
    For feet, two positions are available (foot and syllable).
    ```typst
    #foot("\\t dZ En",
      symbol: ("1", "2"))
    ```
  ],
  [
    #figure(
      caption: [Array for prosodic symbols],
      foot("\\t dZ En", symbol: ("1", "2"), scale: 0.7),
    )
  ],
) <fig-symbol2>

#grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  align: (left + horizon, top),
  [
    For feet with moras, three positions can be changed should the user prefer to alter the default symbol for moras.
    ```typst
    #foot-mora("\\t dZ En",
      symbol: ("1", "2", "3"))
    ```
  ],
  [

    #figure(
      caption: [Array for prosodic symbols],
      foot-mora("\\t dZ En", symbol: ("1", "2", "3"), scale: 0.7),
    )
  ],
) <fig-symbol4>


#grid(
  columns: (1fr, 1fr),
  gutter: 1em,
  align: (left + horizon, top),
  [
    Finally, syllables can also be changed.
    ```typst
    #syllable("\\t dZ En",
      symbol: ("1",))
    ```
  ],
  [
    #figure(
      caption: [Array for prosodic symbols],
      syllable("\\t dZ En", symbol: ("1",), scale: 0.7),
    )
  ],
) <fig-symbol3>

#pagebreak()


#set page(flipped: true)
= Wider tableaux <app-ot>

As of version 0.5.3, you can have curly braces, commas, as well as superscript and subscript in input and output forms. Content inside `{...}` isn't parsed by the `#ipa()` function, except for tone commands such as `\\tone{51}`. Actual curly braces must be escaped: `\\{...\\}`. Constraint names can now have up to 20 characters. The number of characters allowed in constraint names, as well as the maximum number of constraints in a tableau, has been relaxed, so it's now up to the user to decide what a reasonable tableau should look like. See @code-wide.

#align(center)[
  #grid(
    columns: 1,
    gutter: 1em,
    align: (center + horizon, center + horizon),
    [
      #figure(
        caption: [Code to generate @fig-tableau-long],
        supplement: "Code",
        kind: "code",
        ```typst
        #tableau(
          input: "kraTa_{sub}\\, \\s kraTa^{sup}\\, \\s \\{braces\\}",
          candidates: ("long \\s candidate \\s \\A", "candidate \\s \\B", "candidate \\s \\C"),
          constraints: (
            "Constraint-1", "c2", "c3", "c4", "VeryLongConstraint", "c6", "c7", "c8", "c9", "c10", "c11", "c12", "c13", "c14", "c15",
        ),
          violations: (
            ("", "", "*", "", "", "", "", "", "", "", "*", "", "", "", "*"),
            ("*!", "", "", "", "*", "", "", "", "", "*", "", "", "", "", ""),
            ("", "*!", "", "", "", "", "**", "", "", "", "", "*", "", "", ""),
          ),
          winner: 0,
          dashed-lines: (0,),
          shade: true,
          letters: true,
        )
        ```,
      ) <code-wide>
    ],
    [
      #figure(
        caption: [A wide OT tableau],
        supplement: "Tableau",
        kind: "tableau",
        tableau(
          input: "kraTa_{sub}\\, \\s kraTa^{sup}\\, \\s \\{braces\\}",
          candidates: ("long \\s candidate \\s \\A", "candidate \\s \\B", "candidate \\s \\C"),
          constraints: (
            "Constraint-1",
            "c2",
            "c3",
            "c4",
            "VeryLongConstraint",
            "c6",
            "c7",
            "c8",
            "c9",
            "c10",
            "c11",
            "c12",
            "c13",
            "c14",
            "c15",
          ),
          violations: (
            ("", "", "*", "", "", "", "", "", "", "", "*", "", "", "", "*"),
            ("*!", "", "", "", "*", "", "", "", "", "*", "", "", "", "", ""),
            ("", "*!", "", "", "", "", "**", "", "", "", "", "*", "", "", ""),
          ),
          winner: 0,
          dashed-lines: (0,),
          shade: true,
          letters: true,
        ),
      ) <fig-tableau-long>
    ],
  )
]

#pagebreak()

#set page(flipped: false)

= How can I use Typst offline? <app-editor>

This vignette assumes that you know about Typst, but you may not be very familiar with it. That's why this section exists. For example, while the online app at #link("https://typst.app")[Typst.app] is very useful and practical, most of us prefer to work offline. *How can you use Typst offline then?*

One of the best IDE options out there is to use VS Code with the extension Tinymist @tinymist --- the extension is therefore available for Positron, which is the successor to RStudio. Tinymist is also available as a plugin for NeoVim users. All these options work extremely well because Tinymist is great, and I haven't had any issues thus far: compilation is instantaneous, and `bib` files also work flawlessly.#footnote[Provided that they are clean and do not have any problems regarding fields, repeated entries, etc.]

If you use Quarto, it is very easy to use #logo with your `qmd` files. You need to first declare `typst` as your format (see @code-quarto). Then, import the package inside a `typst` code block and you're done. Now you'll be able to use any function you want. Just remember you need the `{=typst}` suffix every time (which you can automate with a simple snippet in Positron, RStudio, etc.; see #link("https://gdgarcia.ca/posts/2026-03-28-typst_quarto/")[here]).

#align(center)[
  #figure(
    caption: [Using #logo in a Quarto file],
    supplement: "Code",
    kind: "code",
  )[
    ````markdown
    ---
    title: "A Quarto document"
    format: typst
    ---

    ```{=typst}
    #import "@preview/phonokit:0.8.5": *
    ```

    Now you can use any function you want:

    `#syllable("pat"){=typst}`
    ````
  ] <code-quarto>
]

= How do packages work in Typst? <app-packages>

If you've used R, Python, #LaTeX, etc., you are used to installing packages and then importing them. This vignette has imported #logo, of course, which in turn imports CeTZ @cetz as a dependency. As you start using Typst, you will notice that it works a bit differently, and this may not be self-evident at first. As seen in @sec-installation, there are basically two ways to load and use a package, both of which require the function `#import` inside your `typ` document --- notice that you don't install a package _per se_. The traditional way is to import a package from the official Typst collection/repository, which means adding `#import "@preview/phonokit:0.8.5": *` to your `typ` document if you plan on using #logo (assuming version `0.8.5`). The `@preview` bit indicates that the package comes from Typst's official repository. This is what you should do most of the time. Typst packages are cached once you compile a document with a given package.

Another option is to fork, clone or download a package from GitHub and import its `lib.typ` file instead: `#import "PACKAGE_DIRECTORY/lib.typ": *`. There's only one caveat: Typst restricts imports to files within the compilation root and its subdirectories (i.e., you can't load `lib.typ` if the package is in a parent directory or elsewhere in your system). Thus, you may need to use symlinks (this is the same strategy applied to `bib` files if you don't want to have a local copy of your references).

#figure(
  caption: [Creating a symlink to local package],
  supplement: "Code",
  kind: "code",
  ```bash
  # From your working directory:
  ln -s PATH_TO_PACKAGE_DIRECTORY package_name
  ```,
)

Finally, Typst's repository contains sub-directories to keep track of each version of a given package. When a package is updated, nothing happens to the existing version of the package. Instead, a new directory is added with the updated version. That's why you specify the _version_ of a package upon importing: `#import "@preview/phonokit:0.4.0": *`. If you go to Typst's repository on GitHub, you will see that the repository for #logo has one sub-directory for each version of the package. This means that you always know which version of a package you are using. And because previous versions are not removed, backwards compatibility is not an issue. If you are used to #LaTeX and you have the habit of frequently updating your packages, you will appreciate this, as there's no risk of recompiling your document and running into errors because one of the packages you use has been updated with breaking changes.



= Exporting representations as images <app-png>

You may want to use #logo without necessarily adopting Typst. The easiest way to do this is to go to #link("https://typst.app")[Typst.app] to create the structure you need using the page set-up shown in @code-export-png. You can then download the output in PNG format and voilà. You can later add to your #LaTeX or Word document --- this is similar to using #LaTeXiT.

Fortunately, it is also easy to automate this process if you want to do it off-line. First, make sure you install Typst compiler #link("https://typst.app/open-source/")[here]. Then, create a Typst file with your desired representation. One example is provided in @code-export-png, where we replicate @fig-tableau2. In the preamble of the file, notice that we load #logo and then adjust our page settings. You will notice that `fill` is set to `none`, which ensures that our resulting PNG file has transparent background. Finally, both `height` and `width` are set to `auto`, which sets the page size dynamically according to the size of the representation you wish to create. We will call this file `maxent.typ`.

#figure(
  caption: [Example `typ` file to generate a MaxEnt tableau (@fig-tableau2)],
  supplement: "Code",
  kind: "code",
  ```typst
  // Create a file called maxent.typ:
  #import "@preview/phonokit:0.8.5": *
  #set page(width: auto, height: auto, margin: 0.5em, fill: none)
  #maxent(
    input: "kraTa",
    candidates: ("[kra.Ta]", "[ka.Ta]", "[ka.ra.Ta]"),
    constraints: ("Max", "Dep", "*Complex"),
    weights: (2.5, 1.8, 1),
    violations: (
      (0, 0, 1),
      (1, 0, 0),
      (0, 1, 0),
    ),
    visualize: true, // Show probability bars (default)
  )
  ```,
) <code-export-png>

After having created the file in question, simply run the command shown in @code-bash-compile from Terminal. This will generate a PNG file called `maxent.png` with 500 pixels per inch.

#figure(
  caption: [Compile to PNG in terminal],
  supplement: "Code",
  kind: "code",
  ```bash
  typst compile --ppi 500 maxent.typ maxent.png
  ```,
) <code-bash-compile>

You could go one step further and use a convenient bash script to take a #logo function and generate a PNG figure for any given representation. If you're not familiar with bash scripting, you can use any AI agent to create such a script. An example is provided in @code-bash-script. The script allows you to run the function `phonokit()` from your terminal. Inside the function, you can use any #logo function. For example, if you wanted to create a PNG figure for the syllable "ast", you would simply run `phonokit(syllable("ast"))`. The script also gives you the option to set your resolution. By default, the output is saved with a time stamp to your desktop (I'm using Mac OS for reference).

#figure(
  caption: [Syllable "ast" generated as a PNG file],
  syllable("ast"),
)

#figure(
  caption: [Bash script to export PNGs],
  supplement: "Code",
  kind: "code",
  ```bash
  # NOTE: Function to generate PNG figures using Phonokit
  # Adjust Phonokit version and destination as needed
  phonokit() {
    local code="$1"
    local ppi="${2:-500}"
    local timestamp=$(date +%Y%m%d_%H%M%S)
    local output="$HOME/Desktop/phonokit_output_${timestamp}.png"
    local tmp=$(mktemp /tmp/phonokit-XXXXXX.typ)

    cat > "$tmp" << EOF
  #import "@preview/phonokit:0.8.5": *
  #set page(width: auto, height: auto, margin: 0.5em, fill: none)
  $code
  EOF

    typst compile --ppi "$ppi" "$tmp" "$output"
    rm "$tmp"

    echo "Saved to $output"
  }
  ```,
) <code-bash-script>


= Useful NeoVim keymaps <app-nvim>

If you use NeoVim, you may want to set some keymaps for Typst files. @code-keymaps shows a simplified version of the keymaps I use along with two key plugins: Tinymist (`neovim/nvim-lspconfig`), already mentioned, and `typst-preview` (`chomosuke/typst-preview.nvim`), which allows you to preview `typ` files live in the browser. In a nutshell, these commands could be useful: `\p` to preview a `typ` file on the browser and `\c` to compile the document to a `PDF`. The other two commands listed in @code-keymaps are also useful: `\i` generates a `PNG` file from the `typ` document (see @app-png), and `\s` stops the preview.



#figure(
  caption: [Useful NeoVim keymaps],
  supplement: "Code",
  kind: "code",
  ```lua
  vim.api.nvim_create_autocmd("FileType", {
    pattern = "typst",
    callback = function()
      vim.keymap.set("n", "<localleader>i", function()
        local file = vim.fn.expand("%")
        local png_name = vim.fn.expand("%:r") .. ".png"
        vim.fn.system("typst compile --format png --ppi 500 " .. vim.fn.shellescape(file))
        if vim.v.shell_error == 0 then
          print("✓ Exported: " .. png_name)
        else
          print("✗ PNG export failed!")
        end
      end, { desc = "Export Typst to PNG (500 ppi)", buffer = true })
      vim.keymap.set("n", "<localleader>p", "<cmd>TypstPreview<cr>", { desc = "Typst Preview", buffer = true })
      vim.keymap.set("n", "<localleader>s", "<cmd>TypstPreviewStop<cr>", { desc = "Typst Preview Stop", buffer = true })
      vim.keymap.set("n", "<localleader>c", function()
        local file = vim.fn.expand("%")
        local pdf_name = vim.fn.expand("%:r") .. ".pdf"

        vim.fn.system("typst compile " .. vim.fn.shellescape(file))

        if vim.v.shell_error == 0 then
          print("✓ Compiled: " .. pdf_name)
        else
          print("✗ Compilation failed!")
        end
      end, { desc = "Export Typst to PDF", buffer = true })
    end,
  })
  ```,
) <code-keymaps>

= Extras <sec-extras>

The `extras.typ` module provides convenience symbols and helper functions.

== Arrows <sec-arrows>

#align(center)[
  #table(
    columns: (auto, auto, auto),
    align: (left, center, left),
    stroke: none,
    inset: (x: 0.5em, y: 0.7em),
    table.hline(),
    [*Function*], [*Symbol*], [*Description*],
    table.hline(),
    [`#a-r`], [#a-r], [Right arrow],
    [`#a-l`], [#a-l], [Left arrow],
    [`#a-u`], [#a-u], [Up arrow],
    [`#a-d`], [#a-d], [Down arrow],
    [`#a-lr`], [#a-lr], [Bidirectional arrow],
    [`#a-ud`], [#a-ud], [Vertical bidirectional arrow],
    [`#a-sr`], [#a-sr], [Squiggly right arrow],
    [`#a-sl`], [#a-sl], [Squiggly left arrow],
    [`#a-r-large`], [#a-r-large], [Large right arrow with spacing],
    table.hline(),
  )

]

== Greek symbols <sec-greek>

These render upright (non-italicized), unlike math-mode `$sigma$`.

#align(center)[
  #table(
    columns: (auto, auto, auto, auto, auto, auto),
    align: (left, center) * 3,
    stroke: none,
    inset: (x: 0.5em, y: 0.7em),
    table.hline(),
    [*Function*], [*Sym.*], [*Function*], [*Sym.*], [*Function*], [*Sym.*],
    table.hline(),
    [`#alpha`], [#alpha], [`#mu`], [#mu], [`#tau`], [#tau],
    [`#beta`], [#beta], [`#phi`], [#phi], [`#omega`], [#omega],
    [`#gamma`], [#gamma], [`#pi`], [#pi], [`#cap-phi`], [#cap-phi],
    [`#delta`], [#delta], [`#sigma`], [#sigma], [`#cap-sigma`], [#cap-sigma],
    [`#lambda`], [#lambda], [], [], [`#cap-omega`], [#cap-omega],
    table.hline(),
  )
]

== Utilities

#align(center)[
  #table(
    columns: (auto, auto),
    align: (left, left),
    stroke: none,
    inset: (x: 0.5em, y: 0.7em),
    table.hline(),
    [*Function*], [*Description*],
    table.hline(),
    [`#blank()`], [Underline blank for fill-in exercises or SPE rules],
    [], [Width is adjustable: `#blank(width: 4em)`],
    [`#extra[...]`], [Wraps content in ⟨angle brackets⟩ for extrametricality: `#extra[tion]` #sym.arrow.r #extra[tion]],
    table.hline(),
  )
]

= More information, questions, suggestions


If you have any questions, visit #link("https://github.com/guilhermegarcia/phonokit")[`github.com/guilhermegarcia/phonokit`], where you will find all the code for the package. You will also find a #link("https://github.com/guilhermegarcia/phonokit/discussions")[discussion page]. If you find a bug or typo, or if you'd like to suggest a feature, please open an issue in the repository --- this will help improve the package. This is an ongoing project that started in December 2025, so there is _a lot_ to be improved.

#import "/lib.typ": *

// Above 12pt, a tree in text twice as large is twice as large: no distance stays behind.
// At 12pt and below, the distances don't depend on the text, only the labels do.
#let trees = (
  geom(ph: "t"),
  geom(ph: "a", ui-lang: "fr", scale: 0.8),
  geom(ph: "i:", segment: none, timing: false),
  geom-group((ph: "a"), (ph: "n", scale: 0.7), gap: 2, arrows: (("nasal2", "root1"),)),
)
#let size(tree, pt) = measure(text(size: pt, tree))
#let same(a, b) = calc.abs(a - b) < 0.001pt

#context for tree in trees {
  let (small, large) = (size(tree, 12pt), size(tree, 24pt))
  assert(same(large.width, 2 * small.width) and same(large.height, 2 * small.height), message: repr((small, large)))
}
#context {
  assert.eq(canvas-unit(1), 1cm)
  assert.eq(canvas-unit(0.5), 0.5cm)
}
#set text(size: 18pt)
#context assert.eq(canvas-unit(2), 3cm)

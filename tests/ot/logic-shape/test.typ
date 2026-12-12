#import "/lib.typ": *

#let c = ("a", "b")
#let k = ("C1", "C2")

// tableau: rows, cells, winner and dashed lines must match the candidates and
// constraints. A mismatch used to be dropped or left blank silently.
#assert-panic(() => tableau(candidates: c, constraints: k, violations: (("", "*"),))) // a row missing
#assert-panic(() => tableau(candidates: c, constraints: k, violations: (("", "*", "*"), ("*!", "")))) // extra cell
#assert-panic(() => tableau(candidates: c, constraints: k, violations: (("",), ("*!", "")))) // cell missing
#assert-panic(() => tableau(candidates: c, constraints: k, violations: (("", "*"), ("*!", "")), winner: 2))
#assert-panic(() => tableau(candidates: c, constraints: k, violations: (("", "*"), ("*!", "")), winner: -1))
#assert-panic(() => tableau(candidates: c, constraints: k, violations: (("", "*"), ("*!", "")), dashed-lines: (1,)))
#tableau(candidates: c, constraints: k, violations: (("", "*"), ("*!", "")), winner: 1, dashed-lines: (0,))
#tableau(candidates: c, constraints: k, violations: (("", "*"), ("*!", "")), winner: none)

// Weighted tableaux: the number of weights must match the constraints. A
// mismatch used to fail with "cell's colspan would cause it to exceed..."
#let v = ((0, 1), (1, 0))
#assert-panic(() => maxent(candidates: c, constraints: k, weights: (1,), violations: v))
#assert-panic(() => maxent(candidates: c, constraints: k, weights: (1, 2), violations: ((0, 1),)))
#assert-panic(() => hg(candidates: c, constraints: k, weights: (1, 2, 3), violations: v))
#assert-panic(() => nhg-demo(candidates: c, constraints: k, weights: (1,), violations: v))
#assert-panic(() => nhg-demo(candidates: c, constraints: k, weights: (1, 2), violations: v, probabilities: (0.5,)))
#assert-panic(() => nhg(candidates: c, constraints: k, weights: (1,), violations: v))
// num-simulations: 0 used to fail with "cannot divide by zero"
#assert-panic(() => nhg(candidates: c, constraints: k, weights: (1, 2), violations: v, num-simulations: 0))
#maxent(candidates: c, constraints: k, weights: (1, 2), violations: v)
#hg(candidates: c, constraints: k, weights: (1, 2), violations: v)
#nhg-demo(candidates: c, constraints: k, weights: (1, 2), violations: v, probabilities: (0.7, 0.3))
#nhg(candidates: c, constraints: k, weights: (1, 2), violations: v, num-simulations: 1, seed: 1)

// hasse: a contradictory ranking used to be drawn anyway
#assert-panic(() => hasse((("A", "B", 0), ("B", "A", 1))))
#assert-panic(() => hasse((("A", "B", 0), ("B", "C", 1), ("C", "A", 2))))
#assert-panic(() => hasse((("A", "A", 0),)))
#hasse((("A", "B", 0), ("B", "C", 1), ("A", "C", 0), ("D",)))

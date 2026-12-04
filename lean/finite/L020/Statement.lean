namespace QuantumLaw

/-- Each pair is an ABCD subset mask for a bit string and its integer multiplicity. -/
def atoms : List (Nat × Nat) := [(0, 4), (12, 2), (9, 6), (13, 3), (2, 3), (6, 6)]

def countCell (group cell : Nat) : Nat :=
  atoms.foldl (fun total atom =>
    if (atom.1 &&& group) = cell then total + atom.2 else total) 0

/-- Product of n^n over marginal cells, with 0^0 = 1. -/
def factor (group : Nat) : Nat :=
  (List.range 16).foldl (fun product cell =>
    let n := countCell group cell
    product * n ^ n) 1

def numerator : Nat :=
  factor 1 * factor 2 * factor 7 * factor 11 * factor 12

def denominator : Nat :=
  factor 3 * factor 5 * factor 6 * factor 9 * factor 10

/-- The reweighted six-atom counts at e = 1/8 give the exact odds 3³⁶5²⁰/(2¹⁸11¹¹13¹³) < 1 for 2^(24 Ing), with d₁ = 0.
Source: ideas/I001.md, A negative witness on the single exact Markov face and Attack §2.
Exponentiate the balanced entropy forms after multiplication by total count 24. Cross-multiply positive factors. For d₁ the numerator is f(B)f(ABC) and denominator f(AB)f(BC). Only proper marginals enter. -/
def Claim : Prop :=
  numerator * (2^18 * 11^11 * 13^13) = denominator * (3^36 * 5^20) ∧
    numerator < denominator ∧
    factor 2 * factor 7 = factor 3 * factor 6

end QuantumLaw

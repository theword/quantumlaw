namespace QuantumLaw

/-- Upper bound on 5d[J−5t−(4k+1)/5] for d=2^k, using a≤1 in g=2−2/d−a. -/
def scaledUpperGap (k : Nat) : Int :=
  let d := (2 : Int) ^ k
  let upperJ := ((k : Int) - 2) * d + 3
  let lowerT := 2 * d - 4
  5 * (upperJ - 5 * lowerT) - (4 * (k : Int) + 1) * d

/-- At c = 5, k = 61 is the first positive integer for which J−5t exceeds (4k+1)/5.
Source: ideas/I004.md, Attack §1j, §3 and Verdict.
Multiply the gap by 5d. The chord bound gives J ≥ k−2+2/d, t ≤ 2−2/d.
For k=1 through 60 the opposite bounds J ≤ k−2+3/d, t ≥ 2−4/d suffice. -/
def Claim : Prop :=
  let d := (2 : Int) ^ 61
  let lowerJ := (61 - 2) * d + 2
  let upperT := 2 * d - 2
  let scaledGap := 5 * (lowerJ - 5 * upperT) - (4 * 61 + 1) * d
  scaledGap = 60 ∧ 0 < scaledGap ∧
    ((List.range 60).all fun j => decide (scaledUpperGap (j + 1) < 0)) = true

end QuantumLaw

namespace QuantumLaw

/-- The fair phase-flag witness has 2^(4 Ing) = 729/1024 < 1 when x = y = z = 0.
Source: ideas/I005.md, Attack §1, Conjecture Q.
Multiply Ing = −I(A:B) by 4 and exponentiate. Counts for A, B and AB give the products of n^n below. The denominator is 4^4 times the joint product. -/
def Claim : Prop :=
  let total := (4 : Nat)
  let a := 3^3 * 1^1
  let b := 1^1 * 3^3
  let ab := 1^1 * 2^2 * 1^1
  a * b * 1024 = total^total * ab * 729 ∧ a * b < total^total * ab

end QuantumLaw

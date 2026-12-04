namespace QuantumLaw

/-- At k = 25 and η ≤ 1/1000 the first budget requires at least 20.642 per copy, above the ceiling 101/5.
Source: ideas/I004.md, Exact input entropies and Attack §§1i,2.
Multiply both per-copy bounds by 1000. Inputs are J ≥ 23, t ≤ 2, N ≤ 358 and the uncertainty ceiling (4k+1)/5. -/
def Claim : Prop :=
  (1000 : Int) * (23 - 2) - 358 = 20642 ∧
    20642 - (1000 / 5 : Int) * (4 * 25 + 1) = 442 ∧
    (0 : Int) < 442

end QuantumLaw

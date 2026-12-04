namespace QuantumLaw

/-- Twice the sum of k per-step slacks after cancellation of adjacent endpoints. -/
def summed (ing b s : Int) (a : Nat → Int) (k : Nat) : Int :=
  let n : Int := k
  2 * (a 0 - a k + n * ing + n * b) + n * (n * s) - n * s

/-- Summing K replica steps with charge b + js gives K·Ing + a₀ − a_K + Kb + K(K−1)s/2 ≥ 0.
Source: ideas/I003.md, Theorem 1 steps 2–3; ideas/I002.md, Attack §2, A stronger conclusion; ideas/I006.md, Theorem 1.
Multiplied by 2. The quadratic charge is written as k(ks)−ks. Integer inputs aⱼ denote the successive CMIs; no monotonicity of a is needed. -/
def Claim : Prop :=
  ∀ (ing b s : Int) (a : Nat → Int),
    (∀ j : Nat, 0 ≤ ing + a j - a (j + 1) + b + (j : Int) * s) →
    ∀ k : Nat, 0 ≤ summed ing b s a k

end QuantumLaw

theorem QuantumLaw.proof : QuantumLaw.Claim := by
  intro ing b s a step
  exact Nat.rec (motive := fun k => 0 ≤ QuantumLaw.summed ing b s a k)
    (by simp [QuantumLaw.summed])
    (fun k previous =>
      (fun (here : 0 ≤ ing + a k - a (k + 1) + b + (k : Int) * s) =>
        show 0 ≤ 2 * (a 0 - a (k + 1) + ((k : Int) + 1) * ing + ((k : Int) + 1) * b) +
          ((k : Int) + 1) * (((k : Int) + 1) * s) - ((k : Int) + 1) * s from by
          simp only [QuantumLaw.summed] at previous
          simp only [Int.add_mul, Int.mul_add, Int.one_mul]
          omega) (step k))

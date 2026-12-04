theorem QuantumLaw.proof : QuantumLaw.Claim := by
  intro A B AB C AC BC ABC D AD BD ABD CD ACD BCD ABCD unit bits
  simp only [QuantumLaw.conditionalInfo]
  intro hA hB hAB hC hAC hBC hABC hD hAD hBD hABD hCD hACD hBCD hABCD
  exact ⟨by omega, by omega, by omega, by omega, by omega⟩

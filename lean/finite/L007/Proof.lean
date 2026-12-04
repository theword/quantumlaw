theorem QuantumLaw.proof : QuantumLaw.Claim := by
  intro A B AB C AC BC ABC D AD BD ABD CD ACD BCD ABCD
  simp only [QuantumLaw.conditionalInfo] <;> omega

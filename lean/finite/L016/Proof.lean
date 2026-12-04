theorem QuantumLaw.proof : QuantumLaw.Claim := by
  intro AB ABC ABCD ABE ABCE ABCDE sumExtras
  simp only [QuantumLaw.conditionalInfo] <;> omega

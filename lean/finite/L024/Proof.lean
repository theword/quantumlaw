theorem QuantumLaw.proof : QuantumLaw.Claim := by
  intro A B AB C AC BC ABC
  constructor <;> simp only [QuantumLaw.conditionalInfo] <;> omega

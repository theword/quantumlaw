theorem QuantumLaw.proof : QuantumLaw.Claim := by
  intro A B AB C AC BC ABC E AE BE ABE CE ACE BCE ABCE
  simp only [QuantumLaw.conditionalInfo] <;> omega

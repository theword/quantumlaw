theorem QuantumLaw.proof : QuantumLaw.Claim := by
  intro A B AB C D AD BD ABD CD ABCD E AE BE ABE CE DE ADE BDE ABDE CDE ABCDE
  simp only [QuantumLaw.conditionalInfo] <;> omega

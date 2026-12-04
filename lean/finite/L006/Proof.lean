theorem QuantumLaw.proof : QuantumLaw.Claim := by
  intro A B AB C AC BC ABC D AD BD ABD CD ACD ABCD E AE BE ABE CE ACE BCE ABCE DE ADE BDE ABDE CDE ACDE ABCDE
  simp only [QuantumLaw.conditionalInfo] <;> omega

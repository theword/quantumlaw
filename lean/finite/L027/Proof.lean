theorem QuantumLaw.proof : QuantumLaw.Claim := by
  refine ⟨by decide, ?_, ?_⟩
  · unfold QuantumLaw.activeFormsVanish
    decide
  intro A B AB C AC BC ABC D AD BD ABD CD ACD BCD ABCD
  intro active
  unfold QuantumLaw.activeFormsVanish at active
  rcases active with ⟨zeroABGivenC, zeroABGivenD, zeroABGivenE, zeroACGivenB, zeroADGivenB, zeroAEGivenB, zeroBCGivenA, zeroBDGivenA, zeroBEGivenA, zeroCDGivenEmpty, zeroCDGivenA, zeroCDGivenB, zeroCEGivenEmpty, zeroCEGivenA, zeroCEGivenB, zeroDEGivenEmpty, zeroDEGivenA, zeroDEGivenB⟩
  exact ⟨
    (calc
      4 * A - 6 * ABCD =
          (QuantumLaw.conditionalInfo AC BC C ABC)
          + (QuantumLaw.conditionalInfo AD BD D ABD)
          + 2 * (QuantumLaw.conditionalInfo AB BC B ABC)
          + 2 * (QuantumLaw.conditionalInfo AB BD B ABD)
          - (QuantumLaw.conditionalInfo AB ACD B CD)
          - 3 * (QuantumLaw.conditionalInfo AB BCD A CD)
          + 4 * (QuantumLaw.conditionalInfo C D 0 CD)
          - (QuantumLaw.conditionalInfo AC AD A ACD)
          - 3 * (QuantumLaw.conditionalInfo BC BD B BCD)
          - 3 * (QuantumLaw.conditionalInfo C ABCD 0 ABD)
          - 3 * (QuantumLaw.conditionalInfo D ABCD 0 ABC) := by simp only [QuantumLaw.conditionalInfo] <;> omega
      _ = 0 := by simp [zeroABGivenC, zeroABGivenD, zeroACGivenB, zeroADGivenB, zeroAEGivenB, zeroBEGivenA, zeroCDGivenEmpty, zeroCDGivenA, zeroCDGivenB, zeroCEGivenEmpty, zeroDEGivenEmpty]),
    (calc
      4 * B - 6 * ABCD =
          (QuantumLaw.conditionalInfo AC BC C ABC)
          + (QuantumLaw.conditionalInfo AD BD D ABD)
          - 3 * (QuantumLaw.conditionalInfo AB ACD B CD)
          + 2 * (QuantumLaw.conditionalInfo AB AC A ABC)
          + 2 * (QuantumLaw.conditionalInfo AB AD A ABD)
          - (QuantumLaw.conditionalInfo AB BCD A CD)
          + 4 * (QuantumLaw.conditionalInfo C D 0 CD)
          - 3 * (QuantumLaw.conditionalInfo AC AD A ACD)
          - (QuantumLaw.conditionalInfo BC BD B BCD)
          - 3 * (QuantumLaw.conditionalInfo C ABCD 0 ABD)
          - 3 * (QuantumLaw.conditionalInfo D ABCD 0 ABC) := by simp only [QuantumLaw.conditionalInfo] <;> omega
      _ = 0 := by simp [zeroABGivenC, zeroABGivenD, zeroAEGivenB, zeroBCGivenA, zeroBDGivenA, zeroBEGivenA, zeroCDGivenEmpty, zeroCDGivenA, zeroCDGivenB, zeroCEGivenEmpty, zeroDEGivenEmpty]),
    (calc
      2 * AB - 4 * ABCD =
          (QuantumLaw.conditionalInfo AB BC B ABC)
          + (QuantumLaw.conditionalInfo AB BD B ABD)
          - (QuantumLaw.conditionalInfo AB ACD B CD)
          + (QuantumLaw.conditionalInfo AB AC A ABC)
          + (QuantumLaw.conditionalInfo AB AD A ABD)
          - (QuantumLaw.conditionalInfo AB BCD A CD)
          + 2 * (QuantumLaw.conditionalInfo C D 0 CD)
          - (QuantumLaw.conditionalInfo AC AD A ACD)
          - (QuantumLaw.conditionalInfo BC BD B BCD)
          - 2 * (QuantumLaw.conditionalInfo C ABCD 0 ABD)
          - 2 * (QuantumLaw.conditionalInfo D ABCD 0 ABC) := by simp only [QuantumLaw.conditionalInfo] <;> omega
      _ = 0 := by simp [zeroACGivenB, zeroADGivenB, zeroAEGivenB, zeroBCGivenA, zeroBDGivenA, zeroBEGivenA, zeroCDGivenEmpty, zeroCDGivenA, zeroCDGivenB, zeroCEGivenEmpty, zeroDEGivenEmpty]),
    (calc
      2 * C - 2 * ABCD =
          - (QuantumLaw.conditionalInfo AC BC C ABC)
          + (QuantumLaw.conditionalInfo BCD ACD ABCD CD)
          + (QuantumLaw.conditionalInfo AB BC B ABC)
          - (QuantumLaw.conditionalInfo AB ACD B CD)
          + (QuantumLaw.conditionalInfo AB AC A ABC)
          - (QuantumLaw.conditionalInfo AB BCD A CD)
          + (QuantumLaw.conditionalInfo C D 0 CD)
          - (QuantumLaw.conditionalInfo D ABCD 0 ABC) := by simp only [QuantumLaw.conditionalInfo] <;> omega
      _ = 0 := by simp [zeroABGivenC, zeroABGivenE, zeroACGivenB, zeroAEGivenB, zeroBCGivenA, zeroBEGivenA, zeroCDGivenEmpty, zeroDEGivenEmpty]),
    (calc
      4 * AC - 6 * ABCD =
          (QuantumLaw.conditionalInfo AC BC C ABC)
          - (QuantumLaw.conditionalInfo AD BD D ABD)
          + 2 * (QuantumLaw.conditionalInfo BCD ACD ABCD CD)
          + 2 * (QuantumLaw.conditionalInfo AB BD B ABD)
          - (QuantumLaw.conditionalInfo AB ACD B CD)
          + 2 * (QuantumLaw.conditionalInfo AB AC A ABC)
          - 3 * (QuantumLaw.conditionalInfo AB BCD A CD)
          + 2 * (QuantumLaw.conditionalInfo C D 0 CD)
          + (QuantumLaw.conditionalInfo AC AD A ACD)
          - (QuantumLaw.conditionalInfo BC BD B BCD)
          - (QuantumLaw.conditionalInfo C ABCD 0 ABD)
          - 3 * (QuantumLaw.conditionalInfo D ABCD 0 ABC) := by simp only [QuantumLaw.conditionalInfo] <;> omega
      _ = 0 := by simp [zeroABGivenC, zeroABGivenD, zeroABGivenE, zeroADGivenB, zeroAEGivenB, zeroBCGivenA, zeroBEGivenA, zeroCDGivenEmpty, zeroCDGivenA, zeroCDGivenB, zeroCEGivenEmpty, zeroDEGivenEmpty]),
    (calc
      4 * BC - 6 * ABCD =
          (QuantumLaw.conditionalInfo AC BC C ABC)
          - (QuantumLaw.conditionalInfo AD BD D ABD)
          + 2 * (QuantumLaw.conditionalInfo BCD ACD ABCD CD)
          + 2 * (QuantumLaw.conditionalInfo AB BC B ABC)
          - 3 * (QuantumLaw.conditionalInfo AB ACD B CD)
          + 2 * (QuantumLaw.conditionalInfo AB AD A ABD)
          - (QuantumLaw.conditionalInfo AB BCD A CD)
          + 2 * (QuantumLaw.conditionalInfo C D 0 CD)
          - (QuantumLaw.conditionalInfo AC AD A ACD)
          + (QuantumLaw.conditionalInfo BC BD B BCD)
          - (QuantumLaw.conditionalInfo C ABCD 0 ABD)
          - 3 * (QuantumLaw.conditionalInfo D ABCD 0 ABC) := by simp only [QuantumLaw.conditionalInfo] <;> omega
      _ = 0 := by simp [zeroABGivenC, zeroABGivenD, zeroABGivenE, zeroACGivenB, zeroAEGivenB, zeroBDGivenA, zeroBEGivenA, zeroCDGivenEmpty, zeroCDGivenA, zeroCDGivenB, zeroCEGivenEmpty, zeroDEGivenEmpty]),
    (calc
      2 * ABC - 4 * ABCD =
          - (QuantumLaw.conditionalInfo AD BD D ABD)
          + (QuantumLaw.conditionalInfo BCD ACD ABCD CD)
          + (QuantumLaw.conditionalInfo AB BD B ABD)
          - (QuantumLaw.conditionalInfo AB ACD B CD)
          + (QuantumLaw.conditionalInfo AB AD A ABD)
          - (QuantumLaw.conditionalInfo AB BCD A CD)
          + (QuantumLaw.conditionalInfo C D 0 CD)
          - (QuantumLaw.conditionalInfo C ABCD 0 ABD)
          - 2 * (QuantumLaw.conditionalInfo D ABCD 0 ABC) := by simp only [QuantumLaw.conditionalInfo] <;> omega
      _ = 0 := by simp [zeroABGivenD, zeroABGivenE, zeroADGivenB, zeroAEGivenB, zeroBDGivenA, zeroBEGivenA, zeroCDGivenEmpty, zeroCEGivenEmpty, zeroDEGivenEmpty]),
    (calc
      2 * D - 2 * ABCD =
          - (QuantumLaw.conditionalInfo AD BD D ABD)
          + (QuantumLaw.conditionalInfo BCD ACD ABCD CD)
          + (QuantumLaw.conditionalInfo AB BD B ABD)
          - (QuantumLaw.conditionalInfo AB ACD B CD)
          + (QuantumLaw.conditionalInfo AB AD A ABD)
          - (QuantumLaw.conditionalInfo AB BCD A CD)
          + (QuantumLaw.conditionalInfo C D 0 CD)
          - (QuantumLaw.conditionalInfo C ABCD 0 ABD) := by simp only [QuantumLaw.conditionalInfo] <;> omega
      _ = 0 := by simp [zeroABGivenD, zeroABGivenE, zeroADGivenB, zeroAEGivenB, zeroBDGivenA, zeroBEGivenA, zeroCDGivenEmpty, zeroCEGivenEmpty]),
    (calc
      4 * AD - 6 * ABCD =
          - (QuantumLaw.conditionalInfo AC BC C ABC)
          + (QuantumLaw.conditionalInfo AD BD D ABD)
          + 2 * (QuantumLaw.conditionalInfo BCD ACD ABCD CD)
          + 2 * (QuantumLaw.conditionalInfo AB BC B ABC)
          - (QuantumLaw.conditionalInfo AB ACD B CD)
          + 2 * (QuantumLaw.conditionalInfo AB AD A ABD)
          - 3 * (QuantumLaw.conditionalInfo AB BCD A CD)
          + 2 * (QuantumLaw.conditionalInfo C D 0 CD)
          + (QuantumLaw.conditionalInfo AC AD A ACD)
          - (QuantumLaw.conditionalInfo BC BD B BCD)
          - 3 * (QuantumLaw.conditionalInfo C ABCD 0 ABD)
          - (QuantumLaw.conditionalInfo D ABCD 0 ABC) := by simp only [QuantumLaw.conditionalInfo] <;> omega
      _ = 0 := by simp [zeroABGivenC, zeroABGivenD, zeroABGivenE, zeroACGivenB, zeroAEGivenB, zeroBDGivenA, zeroBEGivenA, zeroCDGivenEmpty, zeroCDGivenA, zeroCDGivenB, zeroCEGivenEmpty, zeroDEGivenEmpty]),
    (calc
      4 * BD - 6 * ABCD =
          - (QuantumLaw.conditionalInfo AC BC C ABC)
          + (QuantumLaw.conditionalInfo AD BD D ABD)
          + 2 * (QuantumLaw.conditionalInfo BCD ACD ABCD CD)
          + 2 * (QuantumLaw.conditionalInfo AB BD B ABD)
          - 3 * (QuantumLaw.conditionalInfo AB ACD B CD)
          + 2 * (QuantumLaw.conditionalInfo AB AC A ABC)
          - (QuantumLaw.conditionalInfo AB BCD A CD)
          + 2 * (QuantumLaw.conditionalInfo C D 0 CD)
          - (QuantumLaw.conditionalInfo AC AD A ACD)
          + (QuantumLaw.conditionalInfo BC BD B BCD)
          - 3 * (QuantumLaw.conditionalInfo C ABCD 0 ABD)
          - (QuantumLaw.conditionalInfo D ABCD 0 ABC) := by simp only [QuantumLaw.conditionalInfo] <;> omega
      _ = 0 := by simp [zeroABGivenC, zeroABGivenD, zeroABGivenE, zeroADGivenB, zeroAEGivenB, zeroBCGivenA, zeroBEGivenA, zeroCDGivenEmpty, zeroCDGivenA, zeroCDGivenB, zeroCEGivenEmpty, zeroDEGivenEmpty]),
    (calc
      2 * ABD - 4 * ABCD =
          - (QuantumLaw.conditionalInfo AC BC C ABC)
          + (QuantumLaw.conditionalInfo BCD ACD ABCD CD)
          + (QuantumLaw.conditionalInfo AB BC B ABC)
          - (QuantumLaw.conditionalInfo AB ACD B CD)
          + (QuantumLaw.conditionalInfo AB AC A ABC)
          - (QuantumLaw.conditionalInfo AB BCD A CD)
          + (QuantumLaw.conditionalInfo C D 0 CD)
          - 2 * (QuantumLaw.conditionalInfo C ABCD 0 ABD)
          - (QuantumLaw.conditionalInfo D ABCD 0 ABC) := by simp only [QuantumLaw.conditionalInfo] <;> omega
      _ = 0 := by simp [zeroABGivenC, zeroABGivenE, zeroACGivenB, zeroAEGivenB, zeroBCGivenA, zeroBEGivenA, zeroCDGivenEmpty, zeroCEGivenEmpty, zeroDEGivenEmpty]),
    (calc
      2 * CD - 4 * ABCD =
          - (QuantumLaw.conditionalInfo AC BC C ABC)
          - (QuantumLaw.conditionalInfo AD BD D ABD)
          + 2 * (QuantumLaw.conditionalInfo BCD ACD ABCD CD)
          + (QuantumLaw.conditionalInfo AB BC B ABC)
          + (QuantumLaw.conditionalInfo AB BD B ABD)
          - 2 * (QuantumLaw.conditionalInfo AB ACD B CD)
          + (QuantumLaw.conditionalInfo AB AC A ABC)
          + (QuantumLaw.conditionalInfo AB AD A ABD)
          - 2 * (QuantumLaw.conditionalInfo AB BCD A CD)
          - (QuantumLaw.conditionalInfo C ABCD 0 ABD)
          - (QuantumLaw.conditionalInfo D ABCD 0 ABC) := by simp only [QuantumLaw.conditionalInfo] <;> omega
      _ = 0 := by simp [zeroABGivenC, zeroABGivenD, zeroABGivenE, zeroACGivenB, zeroADGivenB, zeroAEGivenB, zeroBCGivenA, zeroBDGivenA, zeroBEGivenA, zeroCEGivenEmpty, zeroDEGivenEmpty]),
    (calc
      4 * ACD - 6 * ABCD =
          - (QuantumLaw.conditionalInfo AC BC C ABC)
          - (QuantumLaw.conditionalInfo AD BD D ABD)
          + 4 * (QuantumLaw.conditionalInfo BCD ACD ABCD CD)
          - (QuantumLaw.conditionalInfo AB ACD B CD)
          + 2 * (QuantumLaw.conditionalInfo AB AC A ABC)
          + 2 * (QuantumLaw.conditionalInfo AB AD A ABD)
          - 3 * (QuantumLaw.conditionalInfo AB BCD A CD)
          - (QuantumLaw.conditionalInfo AC AD A ACD)
          + (QuantumLaw.conditionalInfo BC BD B BCD)
          - (QuantumLaw.conditionalInfo C ABCD 0 ABD)
          - (QuantumLaw.conditionalInfo D ABCD 0 ABC) := by simp only [QuantumLaw.conditionalInfo] <;> omega
      _ = 0 := by simp [zeroABGivenC, zeroABGivenD, zeroABGivenE, zeroAEGivenB, zeroBCGivenA, zeroBDGivenA, zeroBEGivenA, zeroCDGivenA, zeroCDGivenB, zeroCEGivenEmpty, zeroDEGivenEmpty]),
    (calc
      4 * BCD - 6 * ABCD =
          - (QuantumLaw.conditionalInfo AC BC C ABC)
          - (QuantumLaw.conditionalInfo AD BD D ABD)
          + 4 * (QuantumLaw.conditionalInfo BCD ACD ABCD CD)
          + 2 * (QuantumLaw.conditionalInfo AB BC B ABC)
          + 2 * (QuantumLaw.conditionalInfo AB BD B ABD)
          - 3 * (QuantumLaw.conditionalInfo AB ACD B CD)
          - (QuantumLaw.conditionalInfo AB BCD A CD)
          + (QuantumLaw.conditionalInfo AC AD A ACD)
          - (QuantumLaw.conditionalInfo BC BD B BCD)
          - (QuantumLaw.conditionalInfo C ABCD 0 ABD)
          - (QuantumLaw.conditionalInfo D ABCD 0 ABC) := by simp only [QuantumLaw.conditionalInfo] <;> omega
      _ = 0 := by simp [zeroABGivenC, zeroABGivenD, zeroABGivenE, zeroACGivenB, zeroADGivenB, zeroAEGivenB, zeroBEGivenA, zeroCDGivenA, zeroCDGivenB, zeroCEGivenEmpty, zeroDEGivenEmpty])⟩

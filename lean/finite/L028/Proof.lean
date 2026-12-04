theorem QuantumLaw.proof : QuantumLaw.Claim := by
  refine ⟨by decide, ?_, ?_⟩
  · unfold QuantumLaw.activeFormsVanish
    decide
  intro A B AB C AC BC ABC D AD BD ABD CD ACD BCD ABCD
  intro active
  unfold QuantumLaw.activeFormsVanish at active
  rcases active with ⟨zeroABGivenC, zeroABGivenD, zeroACGivenB, zeroADGivenB, zeroAEGivenEmpty, zeroAEGivenB, zeroBCGivenA, zeroBDGivenA, zeroBEGivenEmpty, zeroBEGivenA, zeroCDGivenEmpty, zeroCDGivenA, zeroCDGivenB, zeroCEGivenEmpty, zeroDEGivenEmpty⟩
  exact ⟨
    (calc
      4 * A - 6 * ABCD =
          (QuantumLaw.conditionalInfo AC BC C ABC)
          + (QuantumLaw.conditionalInfo AD BD D ABD)
          + 2 * (QuantumLaw.conditionalInfo AB BC B ABC)
          + 2 * (QuantumLaw.conditionalInfo AB BD B ABD)
          + 3 * (QuantumLaw.conditionalInfo A ABCD 0 BCD)
          - 4 * (QuantumLaw.conditionalInfo AB ACD B CD)
          - 3 * (QuantumLaw.conditionalInfo B ABCD 0 ACD)
          + 4 * (QuantumLaw.conditionalInfo C D 0 CD)
          - (QuantumLaw.conditionalInfo AC AD A ACD)
          - 3 * (QuantumLaw.conditionalInfo BC BD B BCD)
          - 3 * (QuantumLaw.conditionalInfo C ABCD 0 ABD)
          - 3 * (QuantumLaw.conditionalInfo D ABCD 0 ABC) := by simp only [QuantumLaw.conditionalInfo] <;> omega
      _ = 0 := by simp [zeroABGivenC, zeroABGivenD, zeroACGivenB, zeroADGivenB, zeroAEGivenEmpty, zeroAEGivenB, zeroBEGivenEmpty, zeroCDGivenEmpty, zeroCDGivenA, zeroCDGivenB, zeroCEGivenEmpty, zeroDEGivenEmpty]),
    (calc
      4 * B - 6 * ABCD =
          (QuantumLaw.conditionalInfo AC BC C ABC)
          + (QuantumLaw.conditionalInfo AD BD D ABD)
          + (QuantumLaw.conditionalInfo A ABCD 0 BCD)
          - 4 * (QuantumLaw.conditionalInfo AB ACD B CD)
          + 2 * (QuantumLaw.conditionalInfo AB AC A ABC)
          + 2 * (QuantumLaw.conditionalInfo AB AD A ABD)
          - (QuantumLaw.conditionalInfo B ABCD 0 ACD)
          + 4 * (QuantumLaw.conditionalInfo C D 0 CD)
          - 3 * (QuantumLaw.conditionalInfo AC AD A ACD)
          - (QuantumLaw.conditionalInfo BC BD B BCD)
          - 3 * (QuantumLaw.conditionalInfo C ABCD 0 ABD)
          - 3 * (QuantumLaw.conditionalInfo D ABCD 0 ABC) := by simp only [QuantumLaw.conditionalInfo] <;> omega
      _ = 0 := by simp [zeroABGivenC, zeroABGivenD, zeroAEGivenEmpty, zeroAEGivenB, zeroBCGivenA, zeroBDGivenA, zeroBEGivenEmpty, zeroCDGivenEmpty, zeroCDGivenA, zeroCDGivenB, zeroCEGivenEmpty, zeroDEGivenEmpty]),
    (calc
      2 * AB - 4 * ABCD =
          (QuantumLaw.conditionalInfo AB BC B ABC)
          + (QuantumLaw.conditionalInfo AB BD B ABD)
          + (QuantumLaw.conditionalInfo A ABCD 0 BCD)
          - 2 * (QuantumLaw.conditionalInfo AB ACD B CD)
          + (QuantumLaw.conditionalInfo AB AC A ABC)
          + (QuantumLaw.conditionalInfo AB AD A ABD)
          - (QuantumLaw.conditionalInfo B ABCD 0 ACD)
          + 2 * (QuantumLaw.conditionalInfo C D 0 CD)
          - (QuantumLaw.conditionalInfo AC AD A ACD)
          - (QuantumLaw.conditionalInfo BC BD B BCD)
          - 2 * (QuantumLaw.conditionalInfo C ABCD 0 ABD)
          - 2 * (QuantumLaw.conditionalInfo D ABCD 0 ABC) := by simp only [QuantumLaw.conditionalInfo] <;> omega
      _ = 0 := by simp [zeroACGivenB, zeroADGivenB, zeroAEGivenEmpty, zeroAEGivenB, zeroBCGivenA, zeroBDGivenA, zeroBEGivenEmpty, zeroCDGivenEmpty, zeroCDGivenA, zeroCDGivenB, zeroCEGivenEmpty, zeroDEGivenEmpty]),
    (calc
      4 * C - 6 * ABCD =
          - (QuantumLaw.conditionalInfo AC BC C ABC)
          + (QuantumLaw.conditionalInfo AD BD D ABD)
          + 2 * (QuantumLaw.conditionalInfo AB BC B ABC)
          + (QuantumLaw.conditionalInfo A ABCD 0 BCD)
          - 4 * (QuantumLaw.conditionalInfo AB ACD B CD)
          + 2 * (QuantumLaw.conditionalInfo AB AC A ABC)
          - 3 * (QuantumLaw.conditionalInfo B ABCD 0 ACD)
          + 4 * (QuantumLaw.conditionalInfo C D 0 CD)
          - (QuantumLaw.conditionalInfo AC AD A ACD)
          - (QuantumLaw.conditionalInfo BC BD B BCD)
          - (QuantumLaw.conditionalInfo C ABCD 0 ABD)
          - 3 * (QuantumLaw.conditionalInfo D ABCD 0 ABC) := by simp only [QuantumLaw.conditionalInfo] <;> omega
      _ = 0 := by simp [zeroABGivenC, zeroABGivenD, zeroACGivenB, zeroAEGivenEmpty, zeroAEGivenB, zeroBCGivenA, zeroBEGivenEmpty, zeroCDGivenEmpty, zeroCDGivenA, zeroCDGivenB, zeroCEGivenEmpty, zeroDEGivenEmpty]),
    (calc
      2 * AC - 4 * ABCD =
          (QuantumLaw.conditionalInfo AC BC C ABC)
          + (QuantumLaw.conditionalInfo AB BD B ABD)
          + (QuantumLaw.conditionalInfo A ABCD 0 BCD)
          - 2 * (QuantumLaw.conditionalInfo AB ACD B CD)
          + (QuantumLaw.conditionalInfo AB AC A ABC)
          - 2 * (QuantumLaw.conditionalInfo B ABCD 0 ACD)
          + 2 * (QuantumLaw.conditionalInfo C D 0 CD)
          - (QuantumLaw.conditionalInfo BC BD B BCD)
          - (QuantumLaw.conditionalInfo C ABCD 0 ABD)
          - 2 * (QuantumLaw.conditionalInfo D ABCD 0 ABC) := by simp only [QuantumLaw.conditionalInfo] <;> omega
      _ = 0 := by simp [zeroABGivenC, zeroADGivenB, zeroAEGivenEmpty, zeroAEGivenB, zeroBCGivenA, zeroBEGivenEmpty, zeroCDGivenEmpty, zeroCDGivenB, zeroCEGivenEmpty, zeroDEGivenEmpty]),
    (calc
      2 * BC - 4 * ABCD =
          (QuantumLaw.conditionalInfo AC BC C ABC)
          + (QuantumLaw.conditionalInfo AB BC B ABC)
          - 2 * (QuantumLaw.conditionalInfo AB ACD B CD)
          + (QuantumLaw.conditionalInfo AB AD A ABD)
          - (QuantumLaw.conditionalInfo B ABCD 0 ACD)
          + 2 * (QuantumLaw.conditionalInfo C D 0 CD)
          - (QuantumLaw.conditionalInfo AC AD A ACD)
          - (QuantumLaw.conditionalInfo C ABCD 0 ABD)
          - 2 * (QuantumLaw.conditionalInfo D ABCD 0 ABC) := by simp only [QuantumLaw.conditionalInfo] <;> omega
      _ = 0 := by simp [zeroABGivenC, zeroACGivenB, zeroAEGivenB, zeroBDGivenA, zeroBEGivenEmpty, zeroCDGivenEmpty, zeroCDGivenA, zeroCEGivenEmpty, zeroDEGivenEmpty]),
    (calc
      4 * ABC - 10 * ABCD =
          (QuantumLaw.conditionalInfo AC BC C ABC)
          - (QuantumLaw.conditionalInfo AD BD D ABD)
          + 2 * (QuantumLaw.conditionalInfo AB BD B ABD)
          + (QuantumLaw.conditionalInfo A ABCD 0 BCD)
          - 4 * (QuantumLaw.conditionalInfo AB ACD B CD)
          + 2 * (QuantumLaw.conditionalInfo AB AD A ABD)
          - 3 * (QuantumLaw.conditionalInfo B ABCD 0 ACD)
          + 4 * (QuantumLaw.conditionalInfo C D 0 CD)
          - (QuantumLaw.conditionalInfo AC AD A ACD)
          - (QuantumLaw.conditionalInfo BC BD B BCD)
          - 3 * (QuantumLaw.conditionalInfo C ABCD 0 ABD)
          - 5 * (QuantumLaw.conditionalInfo D ABCD 0 ABC) := by simp only [QuantumLaw.conditionalInfo] <;> omega
      _ = 0 := by simp [zeroABGivenC, zeroABGivenD, zeroADGivenB, zeroAEGivenEmpty, zeroAEGivenB, zeroBDGivenA, zeroBEGivenEmpty, zeroCDGivenEmpty, zeroCDGivenA, zeroCDGivenB, zeroCEGivenEmpty, zeroDEGivenEmpty]),
    (calc
      4 * D - 6 * ABCD =
          (QuantumLaw.conditionalInfo AC BC C ABC)
          - (QuantumLaw.conditionalInfo AD BD D ABD)
          + 2 * (QuantumLaw.conditionalInfo AB BD B ABD)
          + (QuantumLaw.conditionalInfo A ABCD 0 BCD)
          - 4 * (QuantumLaw.conditionalInfo AB ACD B CD)
          + 2 * (QuantumLaw.conditionalInfo AB AD A ABD)
          - 3 * (QuantumLaw.conditionalInfo B ABCD 0 ACD)
          + 4 * (QuantumLaw.conditionalInfo C D 0 CD)
          - (QuantumLaw.conditionalInfo AC AD A ACD)
          - (QuantumLaw.conditionalInfo BC BD B BCD)
          - 3 * (QuantumLaw.conditionalInfo C ABCD 0 ABD)
          - (QuantumLaw.conditionalInfo D ABCD 0 ABC) := by simp only [QuantumLaw.conditionalInfo] <;> omega
      _ = 0 := by simp [zeroABGivenC, zeroABGivenD, zeroADGivenB, zeroAEGivenEmpty, zeroAEGivenB, zeroBDGivenA, zeroBEGivenEmpty, zeroCDGivenEmpty, zeroCDGivenA, zeroCDGivenB, zeroCEGivenEmpty, zeroDEGivenEmpty]),
    (calc
      2 * AD - 4 * ABCD =
          (QuantumLaw.conditionalInfo AD BD D ABD)
          + (QuantumLaw.conditionalInfo AB BC B ABC)
          + (QuantumLaw.conditionalInfo A ABCD 0 BCD)
          - 2 * (QuantumLaw.conditionalInfo AB ACD B CD)
          + (QuantumLaw.conditionalInfo AB AD A ABD)
          - 2 * (QuantumLaw.conditionalInfo B ABCD 0 ACD)
          + 2 * (QuantumLaw.conditionalInfo C D 0 CD)
          - (QuantumLaw.conditionalInfo BC BD B BCD)
          - 2 * (QuantumLaw.conditionalInfo C ABCD 0 ABD)
          - (QuantumLaw.conditionalInfo D ABCD 0 ABC) := by simp only [QuantumLaw.conditionalInfo] <;> omega
      _ = 0 := by simp [zeroABGivenD, zeroACGivenB, zeroAEGivenEmpty, zeroAEGivenB, zeroBDGivenA, zeroBEGivenEmpty, zeroCDGivenEmpty, zeroCDGivenB, zeroCEGivenEmpty, zeroDEGivenEmpty]),
    (calc
      2 * BD - 4 * ABCD =
          (QuantumLaw.conditionalInfo AD BD D ABD)
          + (QuantumLaw.conditionalInfo AB BD B ABD)
          - 2 * (QuantumLaw.conditionalInfo AB ACD B CD)
          + (QuantumLaw.conditionalInfo AB AC A ABC)
          - (QuantumLaw.conditionalInfo B ABCD 0 ACD)
          + 2 * (QuantumLaw.conditionalInfo C D 0 CD)
          - (QuantumLaw.conditionalInfo AC AD A ACD)
          - 2 * (QuantumLaw.conditionalInfo C ABCD 0 ABD)
          - (QuantumLaw.conditionalInfo D ABCD 0 ABC) := by simp only [QuantumLaw.conditionalInfo] <;> omega
      _ = 0 := by simp [zeroABGivenD, zeroADGivenB, zeroAEGivenB, zeroBCGivenA, zeroBEGivenEmpty, zeroCDGivenEmpty, zeroCDGivenA, zeroCEGivenEmpty, zeroDEGivenEmpty]),
    (calc
      4 * ABD - 10 * ABCD =
          - (QuantumLaw.conditionalInfo AC BC C ABC)
          + (QuantumLaw.conditionalInfo AD BD D ABD)
          + 2 * (QuantumLaw.conditionalInfo AB BC B ABC)
          + (QuantumLaw.conditionalInfo A ABCD 0 BCD)
          - 4 * (QuantumLaw.conditionalInfo AB ACD B CD)
          + 2 * (QuantumLaw.conditionalInfo AB AC A ABC)
          - 3 * (QuantumLaw.conditionalInfo B ABCD 0 ACD)
          + 4 * (QuantumLaw.conditionalInfo C D 0 CD)
          - (QuantumLaw.conditionalInfo AC AD A ACD)
          - (QuantumLaw.conditionalInfo BC BD B BCD)
          - 5 * (QuantumLaw.conditionalInfo C ABCD 0 ABD)
          - 3 * (QuantumLaw.conditionalInfo D ABCD 0 ABC) := by simp only [QuantumLaw.conditionalInfo] <;> omega
      _ = 0 := by simp [zeroABGivenC, zeroABGivenD, zeroACGivenB, zeroAEGivenEmpty, zeroAEGivenB, zeroBCGivenA, zeroBEGivenEmpty, zeroCDGivenEmpty, zeroCDGivenA, zeroCDGivenB, zeroCEGivenEmpty, zeroDEGivenEmpty]),
    (calc
      2 * CD - 6 * ABCD =
          (QuantumLaw.conditionalInfo AB BC B ABC)
          + (QuantumLaw.conditionalInfo AB BD B ABD)
          + (QuantumLaw.conditionalInfo A ABCD 0 BCD)
          - 4 * (QuantumLaw.conditionalInfo AB ACD B CD)
          + (QuantumLaw.conditionalInfo AB AC A ABC)
          + (QuantumLaw.conditionalInfo AB AD A ABD)
          - 3 * (QuantumLaw.conditionalInfo B ABCD 0 ACD)
          + 2 * (QuantumLaw.conditionalInfo C D 0 CD)
          - (QuantumLaw.conditionalInfo AC AD A ACD)
          - (QuantumLaw.conditionalInfo BC BD B BCD)
          - 2 * (QuantumLaw.conditionalInfo C ABCD 0 ABD)
          - 2 * (QuantumLaw.conditionalInfo D ABCD 0 ABC) := by simp only [QuantumLaw.conditionalInfo] <;> omega
      _ = 0 := by simp [zeroACGivenB, zeroADGivenB, zeroAEGivenEmpty, zeroAEGivenB, zeroBCGivenA, zeroBDGivenA, zeroBEGivenEmpty, zeroCDGivenEmpty, zeroCDGivenA, zeroCDGivenB, zeroCEGivenEmpty, zeroDEGivenEmpty]),
    (calc
      4 * ACD - 10 * ABCD =
          (QuantumLaw.conditionalInfo AC BC C ABC)
          + (QuantumLaw.conditionalInfo AD BD D ABD)
          + (QuantumLaw.conditionalInfo A ABCD 0 BCD)
          - 4 * (QuantumLaw.conditionalInfo AB ACD B CD)
          + 2 * (QuantumLaw.conditionalInfo AB AC A ABC)
          + 2 * (QuantumLaw.conditionalInfo AB AD A ABD)
          - 5 * (QuantumLaw.conditionalInfo B ABCD 0 ACD)
          + 4 * (QuantumLaw.conditionalInfo C D 0 CD)
          - 3 * (QuantumLaw.conditionalInfo AC AD A ACD)
          - (QuantumLaw.conditionalInfo BC BD B BCD)
          - 3 * (QuantumLaw.conditionalInfo C ABCD 0 ABD)
          - 3 * (QuantumLaw.conditionalInfo D ABCD 0 ABC) := by simp only [QuantumLaw.conditionalInfo] <;> omega
      _ = 0 := by simp [zeroABGivenC, zeroABGivenD, zeroAEGivenEmpty, zeroAEGivenB, zeroBCGivenA, zeroBDGivenA, zeroBEGivenEmpty, zeroCDGivenEmpty, zeroCDGivenA, zeroCDGivenB, zeroCEGivenEmpty, zeroDEGivenEmpty]),
    (calc
      4 * BCD - 10 * ABCD =
          (QuantumLaw.conditionalInfo AC BC C ABC)
          + (QuantumLaw.conditionalInfo AD BD D ABD)
          + 2 * (QuantumLaw.conditionalInfo AB BC B ABC)
          + 2 * (QuantumLaw.conditionalInfo AB BD B ABD)
          - (QuantumLaw.conditionalInfo A ABCD 0 BCD)
          - 4 * (QuantumLaw.conditionalInfo AB ACD B CD)
          - 3 * (QuantumLaw.conditionalInfo B ABCD 0 ACD)
          + 4 * (QuantumLaw.conditionalInfo C D 0 CD)
          - (QuantumLaw.conditionalInfo AC AD A ACD)
          - 3 * (QuantumLaw.conditionalInfo BC BD B BCD)
          - 3 * (QuantumLaw.conditionalInfo C ABCD 0 ABD)
          - 3 * (QuantumLaw.conditionalInfo D ABCD 0 ABC) := by simp only [QuantumLaw.conditionalInfo] <;> omega
      _ = 0 := by simp [zeroABGivenC, zeroABGivenD, zeroACGivenB, zeroADGivenB, zeroAEGivenEmpty, zeroAEGivenB, zeroBEGivenEmpty, zeroCDGivenEmpty, zeroCDGivenA, zeroCDGivenB, zeroCEGivenEmpty, zeroDEGivenEmpty])⟩

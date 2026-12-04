namespace QuantumLaw

/-- I(P:Q∣R) from S(PR), S(QR), S(R), S(PQR), including empty R. -/
def conditionalInfo (leftGiven rightGiven condition joint : Int) : Int :=
  leftGiven + rightGiven - condition - joint

def activeFormsVanish (A B AB C AC BC ABC D AD BD ABD CD ACD BCD ABCD : Int) : Prop :=
  /- ABGivenC -/ conditionalInfo AC BC C ABC = 0 ∧
  /- ABGivenD -/ conditionalInfo AD BD D ABD = 0 ∧
  /- ACGivenB -/ conditionalInfo AB BC B ABC = 0 ∧
  /- ADGivenB -/ conditionalInfo AB BD B ABD = 0 ∧
  /- AEGivenEmpty -/ conditionalInfo A ABCD 0 BCD = 0 ∧
  /- AEGivenB -/ conditionalInfo AB ACD B CD = 0 ∧
  /- BCGivenA -/ conditionalInfo AB AC A ABC = 0 ∧
  /- BDGivenA -/ conditionalInfo AB AD A ABD = 0 ∧
  /- BEGivenEmpty -/ conditionalInfo B ABCD 0 ACD = 0 ∧
  /- BEGivenA -/ conditionalInfo AB BCD A CD = 0 ∧
  /- CDGivenEmpty -/ conditionalInfo C D 0 CD = 0 ∧
  /- CDGivenA -/ conditionalInfo AC AD A ACD = 0 ∧
  /- CDGivenB -/ conditionalInfo BC BD B BCD = 0 ∧
  /- CEGivenEmpty -/ conditionalInfo C ABCD 0 ABD = 0 ∧
  /- DEGivenEmpty -/ conditionalInfo D ABCD 0 ABC = 0

/-- Replaces L012: The 15 active rows of R8 force every coordinate to be proportional to its printed representative (rank 14).
Source: ideas/I006.md, Proposition 7, active list and Attack §7.
ABCD fixes the scale. Each result has the form m S(V) − k S(ABCD) = 0 with k/m = r(V)/r(ABCD). Purification duality is applied only to these named forms. -/
def Claim : Prop :=
  let rayABCD : Int := 2
  rayABCD ≠ 0 ∧
  activeFormsVanish 3 3 4 3 4 4 5 3 4 4 5 6 5 5 rayABCD ∧
  ∀ (A B AB C AC BC ABC D AD BD ABD CD ACD BCD ABCD : Int),
    activeFormsVanish A B AB C AC BC ABC D AD BD ABD CD ACD BCD ABCD →
    4 * A - 6 * ABCD = 0 ∧
    4 * B - 6 * ABCD = 0 ∧
    2 * AB - 4 * ABCD = 0 ∧
    4 * C - 6 * ABCD = 0 ∧
    2 * AC - 4 * ABCD = 0 ∧
    2 * BC - 4 * ABCD = 0 ∧
    4 * ABC - 10 * ABCD = 0 ∧
    4 * D - 6 * ABCD = 0 ∧
    2 * AD - 4 * ABCD = 0 ∧
    2 * BD - 4 * ABCD = 0 ∧
    4 * ABD - 10 * ABCD = 0 ∧
    2 * CD - 6 * ABCD = 0 ∧
    4 * ACD - 10 * ABCD = 0 ∧
    4 * BCD - 10 * ABCD = 0

end QuantumLaw

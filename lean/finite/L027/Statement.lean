namespace QuantumLaw

/-- I(P:Q∣R) from S(PR), S(QR), S(R), S(PQR), including empty R. -/
def conditionalInfo (leftGiven rightGiven condition joint : Int) : Int :=
  leftGiven + rightGiven - condition - joint

def activeFormsVanish (A B AB C AC BC ABC D AD BD ABD CD ACD BCD ABCD : Int) : Prop :=
  /- ABGivenC -/ conditionalInfo AC BC C ABC = 0 ∧
  /- ABGivenD -/ conditionalInfo AD BD D ABD = 0 ∧
  /- ABGivenE -/ conditionalInfo BCD ACD ABCD CD = 0 ∧
  /- ACGivenB -/ conditionalInfo AB BC B ABC = 0 ∧
  /- ADGivenB -/ conditionalInfo AB BD B ABD = 0 ∧
  /- AEGivenB -/ conditionalInfo AB ACD B CD = 0 ∧
  /- BCGivenA -/ conditionalInfo AB AC A ABC = 0 ∧
  /- BDGivenA -/ conditionalInfo AB AD A ABD = 0 ∧
  /- BEGivenA -/ conditionalInfo AB BCD A CD = 0 ∧
  /- CDGivenEmpty -/ conditionalInfo C D 0 CD = 0 ∧
  /- CDGivenA -/ conditionalInfo AC AD A ACD = 0 ∧
  /- CDGivenB -/ conditionalInfo BC BD B BCD = 0 ∧
  /- CEGivenEmpty -/ conditionalInfo C ABCD 0 ABD = 0 ∧
  /- CEGivenA -/ conditionalInfo AC BCD A BD = 0 ∧
  /- CEGivenB -/ conditionalInfo BC ACD B AD = 0 ∧
  /- DEGivenEmpty -/ conditionalInfo D ABCD 0 ABC = 0 ∧
  /- DEGivenA -/ conditionalInfo AD BCD A BC = 0 ∧
  /- DEGivenB -/ conditionalInfo BD ACD B AC = 0

/-- Replaces L011: The 18 active rows of R7 force every coordinate to be proportional to its printed representative (rank 14).
Source: ideas/I006.md, Proposition 7, active list and Attack §7.
ABCD fixes the scale. Each result has the form m S(V) − k S(ABCD) = 0 with k/m = r(V)/r(ABCD). Purification duality is applied only to these named forms. -/
def Claim : Prop :=
  let rayABCD : Int := 2
  rayABCD ≠ 0 ∧
  activeFormsVanish 3 3 4 2 3 3 4 2 3 3 4 4 3 3 rayABCD ∧
  ∀ (A B AB C AC BC ABC D AD BD ABD CD ACD BCD ABCD : Int),
    activeFormsVanish A B AB C AC BC ABC D AD BD ABD CD ACD BCD ABCD →
    4 * A - 6 * ABCD = 0 ∧
    4 * B - 6 * ABCD = 0 ∧
    2 * AB - 4 * ABCD = 0 ∧
    2 * C - 2 * ABCD = 0 ∧
    4 * AC - 6 * ABCD = 0 ∧
    4 * BC - 6 * ABCD = 0 ∧
    2 * ABC - 4 * ABCD = 0 ∧
    2 * D - 2 * ABCD = 0 ∧
    4 * AD - 6 * ABCD = 0 ∧
    4 * BD - 6 * ABCD = 0 ∧
    2 * ABD - 4 * ABCD = 0 ∧
    2 * CD - 4 * ABCD = 0 ∧
    4 * ACD - 6 * ABCD = 0 ∧
    4 * BCD - 6 * ABCD = 0

end QuantumLaw

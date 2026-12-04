namespace QuantumLaw

/-- I(P:Q∣R) from S(PR), S(QR), S(R), S(PQR), including empty R. -/
def conditionalInfo (leftGiven rightGiven condition joint : Int) : Int :=
  leftGiven + rightGiven - condition - joint

/-- On complementary four-party coordinates, Ing = I(A:B∣C) + I(C:D∣A).
Source: ideas/I003.md, Attack §1, Implication versus equivalence; ideas/I005.md, Attack §1.
Only the seven complementary proper-group equalities are needed. The empty and full groups do not occur. -/
def Claim : Prop :=
  ∀ (A B AB C AC BC ABC D AD BD ABD CD ACD BCD : Int),
    let M := conditionalInfo A B 0 AB
    let x := conditionalInfo AC BC C ABC
    let y := conditionalInfo AD BD D ABD
    let z := conditionalInfo C D 0 CD
    let ing := x + y + z - M
    let cdA := conditionalInfo AC AD A ACD
    A = BCD → B = ACD → C = ABD → D = ABC →
    AB = CD → AC = BD → BC = AD →
    ing = x + cdA

end QuantumLaw

namespace QuantumLaw

/-- I(P:Q∣R) from S(PR), S(QR), S(R), S(PQR), including empty R. -/
def conditionalInfo (leftGiven rightGiven condition joint : Int) : Int :=
  leftGiven + rightGiven - condition - joint

/-- I(C:AB) − I(C:D) − I(A:B∣D) = d₁ + d₂ − Ing.
Source: ideas/I002.md, Proposition 4; docs/labs/experiments.md, T1. -/
def Claim : Prop :=
  ∀ (A B AB C AC BC ABC D AD BD ABD CD : Int),
    let M := conditionalInfo A B 0 AB
    let x := conditionalInfo AC BC C ABC
    let y := conditionalInfo AD BD D ABD
    let z := conditionalInfo C D 0 CD
    let ing := x + y + z - M
    let d1 := conditionalInfo AB BC B ABC
    let d2 := conditionalInfo AB AC A ABC
    let cAB := conditionalInfo C AB 0 ABC
    cAB - z - y = d1 + d2 - ing

end QuantumLaw

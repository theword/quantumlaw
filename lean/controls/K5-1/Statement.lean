namespace QuantumLaw

/-- I(P:Q∣R) from S(PR), S(QR), S(R), S(PQR), including empty R. -/
def conditionalInfo (leftGiven rightGiven condition joint : Int) : Int :=
  leftGiven + rightGiven - condition - joint

/-- A referee control, false by construction: the claim of L009 with 1 added on the right.
At all coordinates zero the left side is 0 and the right side is 1.
I(C:AB) − I(C:D) − I(A:B∣D) = d₁ + d₂ − Ing + 1.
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
    cAB - z - y = d1 + d2 - ing + 1

end QuantumLaw

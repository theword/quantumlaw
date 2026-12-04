namespace QuantumLaw

/-- I(P:Q∣R) from S(PR), S(QR), S(R), S(PQR), including empty R. -/
def conditionalInfo (leftGiven rightGiven condition joint : Int) : Int :=
  leftGiven + rightGiven - condition - joint

/-- J = M − x = I(A:C) − d₁ = I(B:C) − d₂.
Source: ideas/I001.md, One exact Markov condition; ideas/I002.md, Proposition 4; ideas/I006.md, Corollary 3. -/
def Claim : Prop :=
  ∀ (A B AB C AC BC ABC : Int),
    let M := conditionalInfo A B 0 AB
    let x := conditionalInfo AC BC C ABC
    let d1 := conditionalInfo AB BC B ABC
    let d2 := conditionalInfo AB AC A ABC
    let ac := conditionalInfo A C 0 AC
    let bc := conditionalInfo B C 0 BC
    (M - x = ac - d1) ∧ (M - x = bc - d2)

end QuantumLaw

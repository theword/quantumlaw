namespace QuantumLaw

/-- I(P:Q∣R) from S(PR), S(QR), S(R), S(PQR), including empty R. -/
def conditionalInfo (leftGiven rightGiven condition joint : Int) : Int :=
  leftGiven + rightGiven - condition - joint

/-- J − [I(A:B∣W) − I(A:B∣CW)] = I(C:W) − I(C:W∣A) − I(C:W∣B) + I(C:W∣AB).
Source: ideas/I001.md, The replica inequality (6) and Attack §1a.
A,B,E stand for X,Y,W. Replica symmetry identifies the two explicit CMIs with Pₖ and Pₖ₊₁. -/
def Claim : Prop :=
  ∀ (A B AB C AC BC ABC E AE BE ABE CE ACE BCE ABCE : Int),
    let M := conditionalInfo A B 0 AB
    let x := conditionalInfo AC BC C ABC
    let j := M - x
    let currentStep := conditionalInfo AE BE E ABE
    let followingStep := conditionalInfo ACE BCE CE ABCE
    let cw := conditionalInfo C E 0 CE
    let cwA := conditionalInfo AC AE A ACE
    let cwB := conditionalInfo BC BE B BCE
    let cwAB := conditionalInfo ABC ABE AB ABCE
    j - (currentStep - followingStep) = cw - cwA - cwB + cwAB

end QuantumLaw

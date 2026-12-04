namespace QuantumLaw

/-- I(P:Q∣R) from S(PR), S(QR), S(R), S(PQR), including empty R. -/
def conditionalInfo (leftGiven rightGiven condition joint : Int) : Int :=
  leftGiven + rightGiven - condition - joint

/-- 𝔇 − J + I(C:Z) equals six nonnegative unit-weight CMIs under SSA.
Source: ideas/I003.md, Attack §1, What small defect requires.
The independent fifth register E denotes the source helper. Its entropies are free variables; purification duality is not imposed. -/
def Claim : Prop :=
  ∀ (A B AB C AC BC ABC D AD BD ABD CD ABCD E AE BE ABE CE ACE BCE ABCE ABDE ABCDE : Int),
    let M := conditionalInfo A B 0 AB
    let x := conditionalInfo AC BC C ABC
    let stepNow := conditionalInfo AE BE E ABE
    let stepNext := conditionalInfo ACE BCE CE ABCE
    let learnB := conditionalInfo AE AB A ABE
    let learnA := conditionalInfo BE AB B ABE
    let jointCost := conditionalInfo ABE ABCD AB ABCDE
    let costC := conditionalInfo ABE ABC AB ABCE
    let costD := conditionalInfo ABE ABD AB ABDE
    let j := M - x
    let cz := conditionalInfo C E 0 CE
    let czA := conditionalInfo AC AE A ACE
    let czB := conditionalInfo BC BE B BCE
    (stepNow - stepNext + learnB + learnA + jointCost + costC + costD) - j + cz =
      czA + czB + learnB + learnA + jointCost + costD

end QuantumLaw

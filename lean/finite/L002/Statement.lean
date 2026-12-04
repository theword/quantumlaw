namespace QuantumLaw

/-- I(P:Q∣R) from S(PR), S(QR), S(R), S(PQR), including empty R. -/
def conditionalInfo (leftGiven rightGiven condition joint : Int) : Int :=
  leftGiven + rightGiven - condition - joint

/-- Ing + [I(A:C∣W) − I(A:C∣BW)] and the five helper costs equal eight unit-weight CMIs (E_AC).
Source: ideas/I006.md, Route 1, Lemma A and Attack §1.
The independent fifth register E denotes the source helper. Its entropies are free variables; purification duality is not imposed. -/
def Claim : Prop :=
  ∀ (A B AB C AC BC ABC D AD BD ABD CD ACD ABCD E AE BE ABE CE ACE BCE ABCE DE ADE BDE ABDE CDE ACDE ABCDE : Int),
    let M := conditionalInfo A B 0 AB
    let x := conditionalInfo AC BC C ABC
    let y := conditionalInfo AD BD D ABD
    let z := conditionalInfo C D 0 CD
    let ing := x + y + z - M
    let currentStep := conditionalInfo AE CE E ACE
    let followingStep := conditionalInfo ABE BCE BE ABCE
    let learnC := conditionalInfo AE AC A ACE
    let learnA := conditionalInfo CE AC C ACE
    let jointCost := conditionalInfo ACE ABCD AC ABCDE
    let costB := conditionalInfo ACE ABC AC ABCE
    let costD := conditionalInfo ACE ACD AC ACDE
    let abDW := conditionalInfo ADE BDE DE ABDE
    let awCD := conditionalInfo ACD CDE CD ACDE
    let bwA := conditionalInfo AB AE A ABE
    let bwC := conditionalInfo BC CE C BCE
    let cdW := conditionalInfo CE DE E CDE
    let cwABD := conditionalInfo ABCD ABDE ABD ABCDE
    let dwA := conditionalInfo AD AE A ADE
    let dwB := conditionalInfo BD BE B BDE
    ing + (currentStep - followingStep) + learnC + learnA + jointCost + costB + costD =
      abDW + awCD + bwA + bwC + cdW + cwABD + dwA + dwB

end QuantumLaw

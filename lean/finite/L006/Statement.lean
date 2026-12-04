namespace QuantumLaw

/-- I(P:Q∣R) from S(PR), S(QR), S(R), S(PQR), including empty R. -/
def conditionalInfo (leftGiven rightGiven condition joint : Int) : Int :=
  leftGiven + rightGiven - condition - joint

/-- Q = Ing + I(A:B∣W) − I(A:B∣CW) + I(W:A∣B) + I(W:B∣A) + 3I(W:CD∣AB) is the sum of ten CMIs.
Source: ideas/I006.md, Attack §6, ten-CMI certificate.
The independent fifth register E denotes the source helper. Its entropies are free variables; purification duality is not imposed. -/
def Claim : Prop :=
  ∀ (A B AB C AC BC ABC D AD BD ABD CD ACD ABCD E AE BE ABE CE ACE BCE ABCE DE ADE BDE ABDE CDE ACDE ABCDE : Int),
    let M := conditionalInfo A B 0 AB
    let x := conditionalInfo AC BC C ABC
    let y := conditionalInfo AD BD D ABD
    let z := conditionalInfo C D 0 CD
    let ing := x + y + z - M
    let stepNow := conditionalInfo AE BE E ABE
    let stepNext := conditionalInfo ACE BCE CE ABCE
    let learnB := conditionalInfo AE AB A ABE
    let learnA := conditionalInfo BE AB B ABE
    let jointCost := conditionalInfo ABE ABCD AB ABCDE
    let abDW := conditionalInfo ADE BDE DE ABDE
    let awCD := conditionalInfo ACD CDE CD ACDE
    let bwACD := conditionalInfo ABCD ACDE ACD ABCDE
    let cdW := conditionalInfo CE DE E CDE
    let cwA := conditionalInfo AC AE A ACE
    let cwB := conditionalInfo BC BE B BCE
    let cwABD := conditionalInfo ABCD ABDE ABD ABCDE
    let dwA := conditionalInfo AD AE A ADE
    let dwB := conditionalInfo BD BE B BDE
    let dwABC := conditionalInfo ABCD ABCE ABC ABCDE
    ing + stepNow - stepNext + learnA + learnB + 3 * jointCost =
      abDW + awCD + bwACD + cdW + cwA + cwB + cwABD + dwA + dwB + dwABC

end QuantumLaw

namespace QuantumLaw

/-- I(P:Q∣R) from S(PR), S(QR), S(R), S(PQR), including empty R. -/
def conditionalInfo (leftGiven rightGiven condition joint : Int) : Int :=
  leftGiven + rightGiven - condition - joint

/-- Ing + 𝔇 is the sum of the seven SSA terms of (E2).
Source: ideas/I003.md, Route 1 (E2); ideas/I002.md, Lemma 1 and Attack §2; ideas/I005.md, Route 1.
The independent fifth register E denotes the source helper. Its entropies are free variables; purification duality is not imposed. -/
def Claim : Prop :=
  ∀ (A B AB C AC BC ABC D AD BD ABD CD ABCD E AE BE ABE CE ACE BCE ABCE DE ADE BDE ABDE CDE ABCDE : Int),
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
    let costC := conditionalInfo ABE ABC AB ABCE
    let costD := conditionalInfo ABE ABD AB ABDE
    let jointReturn := conditionalInfo CDE ABCD CD ABCDE
    let cdGivenHelper := conditionalInfo CE DE E CDE
    let abGivenDHelper := conditionalInfo ADE BDE DE ABDE
    let cHelperA := conditionalInfo AC AE A ACE
    let cHelperB := conditionalInfo BC BE B BCE
    let dHelperA := conditionalInfo AD AE A ADE
    let dHelperB := conditionalInfo BD BE B BDE
    ing + (stepNow - stepNext) + learnB + learnA + jointCost + costC + costD =
      jointReturn + cdGivenHelper + abGivenDHelper + cHelperA + cHelperB + dHelperA + dHelperB

end QuantumLaw

namespace QuantumLaw

/-- I(P:Q∣R) from S(PR), S(QR), S(R), S(PQR), including empty R. -/
def conditionalInfo (leftGiven rightGiven condition joint : Int) : Int :=
  leftGiven + rightGiven - condition - joint

/-- mFₘ − (m−1)Gₘ = y + z + 5(m−1)t for every integer m ≥ 2.
Source: ideas/I006.md, Proposition 6 and Attack §6(8); ideas/I001.md, Route 5 (5).
Multiply through by 2 after taking mFₘ and (m−1)Gₘ. With r=m−1, mr=r²+r. The factors multiplying t on the two sides are 2m+11mr and mr+10r²+2r+2. -/
def Claim : Prop :=
  ∀ (A B AB C AC BC ABC D AD BD ABD CD m : Int),
    let M := conditionalInfo A B 0 AB
    let x := conditionalInfo AC BC C ABC
    let y := conditionalInfo AD BD D ABD
    let z := conditionalInfo C D 0 CD
    let ing := x + y + z - M
    let d1 := conditionalInfo AB BC B ABC
    let d2 := conditionalInfo AB AC A ABC
    let t := d1 + d2
    let r := m - 1
    let linearCost := r * t
    let quadraticCost := r * linearCost
    let repeatedIng := r * ing
    let twiceMF := 2 * (repeatedIng + ing) + 2 * M + 2 * (linearCost + t) + 11 * (quadraticCost + linearCost)
    let twiceRG := 2 * repeatedIng + 2 * x + quadraticCost + linearCost + 10 * quadraticCost + 2 * linearCost + 2 * t
    2 ≤ m → twiceMF - twiceRG = 2 * y + 2 * z + 10 * linearCost

end QuantumLaw

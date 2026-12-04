namespace QuantumLaw

/-- I(P:Q∣R) from S(PR), S(QR), S(R), S(PQR), including empty R. -/
def conditionalInfo (leftGiven rightGiven condition joint : Int) : Int :=
  leftGiven + rightGiven - condition - joint

/-- 2F₂ = ZY + y + z + 12t.
Source: ideas/I006.md, Theorem 1 and Corollary 3.
F₂ = Ing + M/2 + 13t/2. The left side is doubled throughout. -/
def Claim : Prop :=
  ∀ (A B AB C AC BC ABC D AD BD ABD CD : Int),
    let M := conditionalInfo A B 0 AB
    let x := conditionalInfo AC BC C ABC
    let y := conditionalInfo AD BD D ABD
    let z := conditionalInfo C D 0 CD
    let ing := x + y + z - M
    let d1 := conditionalInfo AB BC B ABC
    let d2 := conditionalInfo AB AC A ABC
    let t := d1 + d2
    let zy := ing + x + t
    let twiceF := 2 * ing + M + 13 * t
    twiceF = zy + y + z + 12 * t

end QuantumLaw

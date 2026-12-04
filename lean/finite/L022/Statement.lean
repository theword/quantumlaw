namespace QuantumLaw

/-- I(P:Q∣R) from S(PR), S(QR), S(R), S(PQR), including empty R. -/
def conditionalInfo (leftGiven rightGiven condition joint : Int) : Int :=
  leftGiven + rightGiven - condition - joint

/-- The purified locking profile gives Ing = 2, J = m−1+1/d, d₁ = d₂ = 1−1/d and N = 14m+10−2/d.
Source: ideas/I003.md, Attack §1, Choose the purification as the fourth party.
Multiply every entropy by d. The parameters unit=d and bits=dm enter only linearly; the substitution works for arbitrary integer parameters. -/
def Claim : Prop :=
  ∀ (A B AB C AC BC ABC D AD BD ABD CD ACD BCD ABCD unit bits : Int),
    let M := conditionalInfo A B 0 AB
    let x := conditionalInfo AC BC C ABC
    let y := conditionalInfo AD BD D ABD
    let z := conditionalInfo C D 0 CD
    let ing := x + y + z - M
    let d1 := conditionalInfo AB BC B ABC
    let d2 := conditionalInfo AB AC A ABC
    let j := M - x
    let size := A + B + AB + C + AC + BC + ABC + D + AD + BD + ABD + CD + ACD + BCD + ABCD
    A = bits →
    B = bits →
    AB = bits + unit - 1 →
    C = bits + unit →
    AC = bits + unit →
    BC = bits + unit →
    ABC = bits + unit →
    D = bits + unit →
    AD = bits + unit →
    BD = bits + unit →
    ABD = bits + unit →
    CD = bits + unit - 1 →
    ACD = bits →
    BCD = bits →
    ABCD = 0 →
    (ing = 2 * unit) ∧ (j = bits - unit + 1) ∧ (d1 = unit - 1) ∧
    (d2 = unit - 1) ∧ (size = 14 * bits + 10 * unit - 2)

end QuantumLaw

namespace QuantumLaw

/-- I(P:Q∣R) from S(PR), S(QR), S(R), S(PQR), including empty R. -/
def conditionalInfo (leftGiven rightGiven condition joint : Int) : Int :=
  leftGiven + rightGiven - condition - joint

/-- The slack in (7) with L = I(W:CD∣AB) is the sum of six unit-weight CMIs.
Source: ideas/I001.md, The replica inequality (7) and Attack §1a, rows 6–11.
A,B,C,D,E denote X,Y,Z₀,the side information,W. This identity itself requires no replica assumptions. -/
def Claim : Prop :=
  ∀ (A B AB C D AD BD ABD CD ABCD E AE BE ABE CE DE ADE BDE ABDE CDE ABCDE : Int),
    let cd := conditionalInfo C D 0 CD
    let abD := conditionalInfo AD BD D ABD
    let waB := conditionalInfo BE AB B ABE
    let wbA := conditionalInfo AE AB A ABE
    let jointCost := conditionalInfo ABE ABCD AB ABCDE
    let cw := conditionalInfo C E 0 CE
    let cdW := conditionalInfo CE DE E CDE
    let abWCD := conditionalInfo ABCD CDE CD ABCDE
    let abDW := conditionalInfo ADE BDE DE ABDE
    let wdA := conditionalInfo AE AD A ADE
    let wdB := conditionalInfo BE BD B BDE
    let wcABD := conditionalInfo ABDE ABCD ABD ABCDE
    cd + abD + waB + wbA + 2 * jointCost - cw =
      cdW + abWCD + abDW + wdA + wdB + wcABD

end QuantumLaw

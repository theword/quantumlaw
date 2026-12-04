namespace QuantumLaw

/-- I(P:Q∣R) from S(PR), S(QR), S(R), S(PQR), including empty R. -/
def conditionalInfo (leftGiven rightGiven condition joint : Int) : Int :=
  leftGiven + rightGiven - condition - joint

/-- T + U = I(Z*:Z₀E∣XY) + TC(Z*∣XY).
Source: ideas/I005.md, Proposition B(b) and Attack §4.
A,B,C,D,E denote X,Y,Z₀,source E,Z*. The shared sum of individual extra conditional entropies is an arbitrary integer; this cancellation covers every tuple length. -/
def Claim : Prop :=
  ∀ (AB ABC ABCD ABE ABCE ABCDE sumExtras : Int),
    let jointCost := conditionalInfo ABE ABCD AB ABCDE
    let u := conditionalInfo ABCE ABCD ABC ABCDE
    let tcAll := sumExtras + (ABC - AB) - (ABCE - AB)
    let tcExtras := sumExtras - (ABE - AB)
    tcAll + u = jointCost + tcExtras

end QuantumLaw

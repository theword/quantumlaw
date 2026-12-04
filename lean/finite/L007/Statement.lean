namespace QuantumLaw

/-- I(P:Q∣R) from S(PR), S(QR), S(R), S(PQR), including empty R. -/
def conditionalInfo (leftGiven rightGiven condition joint : Int) : Int :=
  leftGiven + rightGiven - condition - joint

/-- I(K:R) + S(K∣XY) − J(X,Y,R) equals I(K:R∣X) + I(K:R∣Y) + I(X:Y∣KR) + S(K∣XYR) − I(X:Y∣K).
Source: ideas/I004.md, What the replica must carry (6) and Attack §1f.
A,B,C,D denote X,Y,K,R. The source states the signed remainder immediately below (6). -/
def Claim : Prop :=
  ∀ (A B AB C AC BC ABC D AD BD ABD CD ACD BCD ABCD : Int),
    let kr := conditionalInfo C D 0 CD
    let xy := conditionalInfo A B 0 AB
    let xyR := conditionalInfo AD BD D ABD
    let krX := conditionalInfo AC AD A ACD
    let krY := conditionalInfo BC BD B BCD
    let xyKR := conditionalInfo ACD BCD CD ABCD
    let xyK := conditionalInfo AC BC C ABC
    kr + (ABC - AB) - (xy - xyR) =
      krX + krY + xyKR + (ABCD - ABD) - xyK

end QuantumLaw

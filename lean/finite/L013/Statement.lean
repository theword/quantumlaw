namespace QuantumLaw

/-- I(P:Q∣R) from S(PR), S(QR), S(R), S(PQR), including empty R. -/
def conditionalInfo (leftGiven rightGiven condition joint : Int) : Int :=
  leftGiven + rightGiven - condition - joint

def entropy : Nat → Int
  | 0 => 0
  | 1 => 5
  | 2 => 3
  | 3 => 6
  | 4 => 3
  | 5 => 5
  | 6 => 4
  | 7 => 6
  | 8 => 3
  | 9 => 5
  | 10 => 4
  | 11 => 6
  | 12 => 6
  | 13 => 5
  | 14 => 5
  | 15 => 4
  | _ => 0

/-- All ordered pairs of masks, including empty and nested pairs. -/
def passesBasic : Bool :=
  (List.range 16).all fun i =>
    (List.range 16).all fun j =>
      let both := i &&& j
      let total := entropy i + entropy j
      decide (entropy (i ||| j) + entropy both ≤ total) &&
        decide (entropy (i - both) + entropy (j - both) ≤ total)

def profile (A B AB C AC BC ABC D AD BD ABD CD ACD BCD ABCD : Int) : List Int :=
  let M := conditionalInfo A B 0 AB
  let x := conditionalInfo AC BC C ABC
  let y := conditionalInfo AD BD D ABD
  let z := conditionalInfo C D 0 CD
  let d1 := conditionalInfo AB BC B ABC
  let d2 := conditionalInfo AB AC A ABC
  let t := d1 + d2
  let ing := x + y + z - M
  let ac := conditionalInfo A C 0 AC
  let size := A + B + AB + C + AC + BC + ABC + D + AD + BD + ABD + CD + ACD + BCD + ABCD
  [size, M, x, y, z, d1, d2, ac, ing, 2 * ing + M + 13 * t,
   ing + x + t, ing + x + 8 * t, 2 * ing + ac + d2 + x]

/-- The C4 witness w satisfies every SSA and WM inequality, x = d₂ = y = z = 0, d₁ = 1 and M = 2, hence Ing = −2.
Source: ideas/I006.md, Proposition 5 and Attack §5.
The profile records N,M,x,y,z,d₁,d₂,I(A:C),Ing,2F₂,ZY,ZY₈,R₂ in order. F₂ is multiplied by 2. -/
def Claim : Prop :=
  passesBasic = true ∧
    profile
      (entropy 1) (entropy 2) (entropy 3) (entropy 4) (entropy 5) (entropy 6) (entropy 7) (entropy 8)
      (entropy 9) (entropy 10) (entropy 11) (entropy 12) (entropy 13) (entropy 14) (entropy 15) =
      [70, 2, 0, 0, 0, 1, 0, 3, -2, 11, -1, 6, -1]

end QuantumLaw

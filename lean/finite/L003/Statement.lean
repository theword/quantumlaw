namespace QuantumLaw

/-- I(P:Q∣R) from S(PR), S(QR), S(R), S(PQR), including empty R. -/
def conditionalInfo (leftGiven rightGiven condition joint : Int) : Int :=
  leftGiven + rightGiven - condition - joint

def entropy : Nat → Int
  | 0 => 0
  | 1 => 3
  | 2 => 3
  | 3 => 4
  | 4 => 2
  | 5 => 3
  | 6 => 3
  | 7 => 4
  | 8 => 2
  | 9 => 3
  | 10 => 3
  | 11 => 4
  | 12 => 4
  | 13 => 3
  | 14 => 3
  | 15 => 2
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

/-- Complement masks containing the purifier in the pure five-party notation. -/
def purified (s : Nat) : Int :=
  if s < 16 then entropy s else entropy (31 - s)

def elemental (p q r : Nat) : Int :=
  purified (p ||| r) + purified (q ||| r) - purified r - purified (p ||| q ||| r)

/-- Pairs in lexicographic order. For each, first the MI and then the three
single conditioners in alphabetical order. -/
def slacks : List Int :=
  [elemental 1 2 0, elemental 1 2 4, elemental 1 2 8, elemental 1 2 16,
   elemental 1 4 0, elemental 1 4 2, elemental 1 4 8, elemental 1 4 16,
   elemental 1 8 0, elemental 1 8 2, elemental 1 8 4, elemental 1 8 16,
   elemental 1 16 0, elemental 1 16 2, elemental 1 16 4, elemental 1 16 8,
   elemental 2 4 0, elemental 2 4 1, elemental 2 4 8, elemental 2 4 16,
   elemental 2 8 0, elemental 2 8 1, elemental 2 8 4, elemental 2 8 16,
   elemental 2 16 0, elemental 2 16 1, elemental 2 16 4, elemental 2 16 8,
   elemental 4 8 0, elemental 4 8 1, elemental 4 8 2, elemental 4 8 16,
   elemental 4 16 0, elemental 4 16 1, elemental 4 16 2, elemental 4 16 8,
   elemental 8 16 0, elemental 8 16 1, elemental 8 16 2, elemental 8 16 4]

/-- R7 satisfies all basic inequalities; N = 46, M = 2, x = y = z = d₁ = d₂ = 0, Ing = −2, F₂ = −1 and ZY = ZY₈ = R₂ = −2.
Source: ideas/I006.md, Proposition 7 and Attack §§4,7; docs/labs/executive-summary.md, What is decided.
The profile records N,M,x,y,z,d₁,d₂,I(A:C),Ing,2F₂,ZY,ZY₈,R₂ in order. F₂ is multiplied by 2. -/
def Claim : Prop :=
  passesBasic = true ∧
    profile
      (entropy 1) (entropy 2) (entropy 3) (entropy 4) (entropy 5) (entropy 6) (entropy 7) (entropy 8)
      (entropy 9) (entropy 10) (entropy 11) (entropy 12) (entropy 13) (entropy 14) (entropy 15) =
      [46, 2, 0, 0, 0, 0, 0, 2, -2, -2, -2, -2, -2] ∧
    slacks =
      [2, 0, 0, 0, 2, 0, 2, 2, 2, 0, 2, 2, 2, 0, 2, 2, 2, 0, 2, 2, 2, 0, 2, 2, 2, 0, 2, 2, 0, 0, 0, 2, 0, 0, 0, 2, 0, 0, 0, 2]

end QuantumLaw

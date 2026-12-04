# lab-5: the fidelity reading

- **What this page is:** the two fidelity readings of `lab-5`, as their reader filed them. The
  first reads the 24 registered statements (`L001` to `L024`). The second reads the seven
  replacements (`L025` to `L031`) written after the first found seven statements to differ.
- **Written by:** a model that wrote none of the statements, on 2026-12-03. Its text below is
  unedited apart from the heading levels.
- **Where things are now:** the second reading says the replacement folders are "not yet in the
  repository"; they were filed with this page, at `lean/finite/L025/` to `L031/`, and the hashes
  in the reading match the filed files. The reader's two Python scripts are not filed in the
  repository, so what they computed stands as the reader's report.
- **Notes on the text below, 2026-12-03, from the review of this page** (the text itself is left
  as written; none of these changes a verdict):
  - `L002`: the reader's written expansion of the left side leaves out `Ing`. The sealed
    statement includes it, and the identity balances only with it.
  - `L014`: the reader's script checks unit and zero vectors for `m = 2` to `8` and random
    inputs for `m = 2` to `39`, which is narrower than the range the text reports and enough
    for the degree-two argument it gives.
  - `L022`: "the other six pairs" are the six coordinates `C`, `D`, `AC`, `AD`, `BC`, `BD`.
- **What a verdict here gives:** `affirms` gives the statement with that hash the approval level
  `reading` of `docs/contracts/claim-package.md`: read by a model, not approved by a person.
  It says nothing about whether Lean accepts a proof. No Lean had been run when these were made.

## lab-5 fidelity reading of the 24 finite statements

- **What this is:** the fidelity reading of `lab-5` (method step 1 in `docs/labs/experiments.md`).
  Each `lean/finite/L<nnn>/Statement.lean` was read against its row ("Claim in lab notation" in
  `docs/labs/lab-5.md`) and against the passage of the idea file that the row cites.
- **Reader:** a Claude model (Anthropic). It did not write the packages, the rows or the findings.
- **As of:** 2026-12-03, on `master` at commit `a51e539`.
- **What was run:** no Lean, `lake` or other checker. Two short Python scripts (integer, `Fraction`
  and `Decimal` arithmetic only) sit in this folder. `check_identities.py` reads each identity
  statement's `let` bindings straight from the frozen file, expands every `conditionalInfo` into a
  linear form over free entropy symbols, and reports the residual of the sealed equation. A
  negative control on two altered copies gave non-zero residuals, as it should.
  `check_values.py` re-types the data of the value, rank and arithmetic claims and recomputes
  them. Each place where a verdict rests on one of these computations says so.
- **How to read a verdict:** `affirms` means the sealed `QuantumLaw.Claim` states the row, no more
  and no less. `differs` and `cannot decide` give no level (`docs/contracts/claim-package.md`).
- **One convention applies to all 24 claims:** each proposition quantifies over `Int` where the
  row's quantities are real entropies. For a linear identity this is equivalent: a linear form
  that vanishes at every integer point has zero coefficients. For `L017` the conclusion is
  literally twice a sum of the hypotheses, so it holds over any ordered ring. I do not raise this
  again claim by claim.

### 1. Verdicts

**17 affirms · 7 differs · 0 cannot decide.**

| Claim | SHA-256 of the `Statement.lean` read | Verdict | Why, in one line |
| --- | --- | --- | --- |
| `L001` | `09c9a6d24511e170bf85d08d61fa628e635cb8b58009eb26431194d980935fd5` | affirms | 𝔇 and the seven right-hand terms match (E2) of I003 term by term; residual zero |
| `L002` | `dde5c742d8e7f0f0cde220ec27745e5bb5748492b71c8d51e397efc547612b99` | affirms | (E_AC) of I006, all 7 left and 8 right terms matched; residual zero |
| `L003` | `8670ba5459f71239f462aad2623eb4793e14edb5aedd764a69d03a02109018ee` | differs | stronger: also requires I(A:C) = 2 and a list of 40 elemental slacks, which the row does not state (all true) |
| `L004` | `d91314aeddd5925e0dc39a1b62bd4ab39f6045ce6691b0b594ed2816c37853fb` | differs | stronger: also requires I(A:C) = 2 and 40 slacks, which the row does not state (all true) |
| `L005` | `0dd5634939532b70596e12606786f0f686d2c4ad779ec67345bcf16a61898f31` | affirms | identity (6) of I001 with explicit CMIs for P_k, P_{k+1}; residual zero |
| `L006` | `7cb52f63edba2818f8dcb6a98ac59e3d8270f4df68fa070533ccd6ae5a1b03c2` | affirms | Q and the ten CMIs of I006 Attack §6 matched one by one; residual zero |
| `L007` | `a33027438742d231206d757ec9630df32b10a2a8714cfb5b6859f35b64c18452` | affirms | unrestricted form of I004 (6), including −I(X:Y∣K); residual zero |
| `L008` | `6bce5a45f1aa77f71fce830c87f251db53c3d1721ff139dbe8b785031d20a0a7` | affirms | the display of I003 Attack §1 rearranged; the six CMIs match; residual zero |
| `L009` | `dc4dc5843d503c213148198a14aa1a00d44c07b4133e18ffdbcf59fcbf4c7b67` | affirms | I002 Proposition 4's identity rearranged; residual zero |
| `L010` | `9cedeecda8761512b8de38ad4c5d2346ec8d34d991c6117f0fdbf21256ca7130` | affirms | the seven complement equalities imply the identity (residual lies in their span) |
| `L011` | `0d25754e8ba84585bbe2bb0b55ee18775826427a9befbdc7a77d5117a7b4e2b8` | differs | weaker: states only rank ≥ 14 (kernel inside the line); "(rank 14)" also needs R7 to satisfy the 18 forms |
| `L012` | `4c21ac12bb6de3e1027f132f9fa9b7f1fc66a8cea3be15f81b82c0c483b47015` | differs | weaker: the same gap as L011, for R8 and its 15 forms |
| `L013` | `5542d4b8f1327b4371e0d20a5401de2a1a9516fe737344d578a8a1f6508d6a4e` | differs | stronger: also requires N = 70, I(A:C) = 3, 2F₂ = 11, ZY = −1, ZY₈ = 6, R₂ = −1 (all true) |
| `L014` | `3dae6ff694579a8bac53e4ad4f19ba6d5504736c6f8d82134b6fc2269d4e9591` | affirms | equals 2·[mFₘ − (m−1)Gₘ] with Fₘ from I001 (5) and Gₘ from I006 P6, for every integer m ≥ 2 |
| `L015` | `442f76d0f4e8320f509742901dea8a8fa3eb7c0b9f749fd07995fd3081997edd` | affirms | 2F₂ = ZY + y + z + 12t with the I006 definitions; residual zero |
| `L016` | `07fbc344116054abe218f21b5f99a8b9cb6f48ca08c40e6fad3c76e32f67b3e2` | affirms | I005 Proposition B(b)'s identity, with T and U as filed in I001; residual zero |
| `L017` | `cd7b58bfdf7e47f77ebcb06ac4672776652cfdde0af3b6bab79a3f2e2b2c5b91` | affirms | 2× the telescoped sum. The "∀ j" hypothesis is equivalent to the row's "j < K", because `a` is free (§2) |
| `L018` | `8aee9edec3a10cc197faa4e2ce1d2787500012a13b374b227d04e99b57835cee` | differs | stronger by one exact-margin conjunct (`… = 442`) the row does not state; inputs only in comments, checked against I004 |
| `L019` | `5c47739d2289cf0166355c63123e2bd9a98a483aae93ca80b5a1735e15cbe852` | differs | stronger by one exact-margin conjunct (`scaledGap = 60`); the comment-only bounds check out against I004 |
| `L020` | `21fcb98146db95ee3353709550ffde3d55154fd89152aa8493bd7044e4629458` | affirms | atoms equal I001's reweighted counts; numerator and denominator are exactly 2^(24 Ing); d₁ product correct |
| `L021` | `3e4e101600399abb1c36e1183f724c73d447f240e08fd883d28234c3bf019ed8` | affirms | the A, B and AB counts (3,1), (1,3), (1,2,1) match I005 Attack §1; the two comparisons are the row's |
| `L022` | `8fd449851824180157aa0ae0ac843c4c4d21c59efaf5044e11df7738b83e112a` | affirms | the 15 hypotheses are I003 Attack §1's table times d; the conclusions are the row times d |
| `L023` | `ba99b54ef6db3e73418d668b9e904f67b76de66d174e1b60592a27691558b887` | affirms | the six CMIs are exactly the terms dropped in rows 6–11 of I001 Attack §1a; residual zero |
| `L024` | `3895f688f0aac9805e12aacd919d89ad847c7f69970f8b589b11f242d857001f` | affirms | both equalities; residuals zero |

All 24 hashes equal the ones registered on `docs/labs/lab-5.md` ("Frozen statements").

Shared helper, read once for every file that has it: `conditionalInfo P Q R J` is
`P + Q − R − J`, which is `S(PR) + S(QR) − S(R) − S(PQR)` for the arguments as named. I checked every
call against this pattern. With the variables named by group, `M = I(A:B)`, `x = I(A:B∣C)`,
`y = I(A:B∣D)`, `z = I(C:D)`, `d₁ = I(A:C∣B)`, `d₂ = I(B:C∣A)` and `Ing = x + y + z − M` match the
lab's notation (`lab-5.md`; `I006`, section 1). Masks follow `registry/conventions.md`
(A = 1, B = 2, C = 4, D = 8; E = 16 where used).

### 2. The claims that do not affirm, and the review's three readings

#### L003 and L004: stronger (extra values)

- **Sealed proposition.** `passesBasic = true ∧ profile(…) = [N, M, x, y, z, d₁, d₂, I(A:C), Ing, 2F₂, ZY, ZY₈, R₂] ∧ slacks = [40 integers]`.
- **What the row states.** The basic inequalities hold, and N, M, x, y, z, d₁, d₂, Ing, F₂, ZY, ZY₈
  and R₂ take the listed values. F₂ = −1 is stated as 2F₂ = −2; the multiplier is said and
  applied.
- **What the proposition requires beyond the row.**
  1. The eighth profile entry, I(A:C) = 2, is not in the row. R₂ uses it, but the row states only
     R₂.
  2. The whole third conjunct is not in the row: the 40 elemental slacks
     `I(p:q∣r)` of the purified five-party vector, in a fixed order. The row mentions "the 40
     slacks" only in its "What rests on it" column, which is not the registered content.
- **The extra parts are true.** I recomputed them in `check_values.py`. L003 has 18 zero slacks at
  exactly I006 P7's 18 forms, and L004 has 15 zeros at its 15 forms.
- **Therefore the statement is stronger than its row.**
- **The rest is faithful.**
  - `passesBasic` runs over all 256 ordered pairs of masks 0–15, the empty and nested cases
    included. It tests both `h(i∪j) + h(i∩j) ≤ h(i) + h(j)` and
    `h(i∖j) + h(j∖i) ≤ h(i) + h(j)`. That is SSA and WM over every pair of groups, which
    `registry/conventions.md` defines as the known cone. `i - both` is natural-number
    subtraction with `both ⊆ i`, so it is `i ∖ j`.
  - The profile formulas match their definitions, R₂ included: `2Ing + I(A:C) + d₂ + x` is I006's
    R_K at K = 2.
  - The typed table is not tied to R7 or R8 by a comment alone. Converted to mask order it equals
    the survey's R7 and R8 rows (`docs/research/literature.md`, the table under "The extreme
    rays"). It also equals Linden–Winter's rays I and II as quoted in I006, Attack §4.
- **A faithful statement** drops the I(A:C) entry and the slack conjunct, or the row is
  re-registered to state them. The slack conjunct is in fact what L011 and L012 lack (below).

#### L013: stronger (extra values)

- **Sealed proposition.** The proposition is `passesBasic ∧ profile = [70, 2, 0, 0, 0, 1, 0, 3, −2, 11, −1, 6, −1]`.
- **What the row states.** The basic inequalities hold, x = d₂ = y = z = 0, d₁ = 1, M = 2 and Ing = −2.
- **Values the proposition also requires.** N = 70, I(A:C) = 3, 2F₂ = 11, ZY = −1, ZY₈ = 6 and R₂ = −1.
  They are all true (computed), but the row does not state them. Therefore the statement is
  stronger.
- **The rest is faithful.** The typed vector is I006 Proposition 5's `w` in mask order. It is also
  ray I plus the increment that I006 Attack §5 gives. Its basic-inequality check is as in L003.
- **A faithful statement** keeps only the six profile entries that the row names, plus the
  basic-inequality conjunct.

#### L011 and L012: weaker (the "rank 14" half)

- **Sealed proposition (L011).**
  `∀` 15 integers, the 18 named forms `= 0` `→` 14 equations
  `m·S(V) − k·S(ABCD) = 0`.
- **The 18 named forms match I006 P7's list.** I expanded each hypothesis under purification, a
  group containing E replaced by its complement. They are exactly I006 P7's list: I(A:B∣X),
  I(A:X∣B) and I(B:X∣A) for X ∈ {C, D, E}, and I(X:X′), I(X:X′∣A) and I(X:X′∣B) for pairs in
  {C, D, E}. Examples: `I(A:B∣E)` becomes `S(BCD) + S(ACD) − S(ABCD) − S(CD)`, and `I(C:E)`
  becomes `S(C) + S(ABCD) − S(ABD)`.
- **The ratios and the implication check out.** Each typed ratio k/m equals r(V)/r(ABCD) for R7.
  Exact rational row reduction (`check_values.py`) gives rank 14, and each of the 14 conclusions
  lies in the row space. So the proposition is true and says "the solution set lies on the line
  through R7".
- **The difference.**
  - The row says the forms force proportionality "(rank 14)". Rank exactly 14 has two halves.
    The solution space must lie inside the line (rank ≥ 14), and the line must lie inside the
    solution space (rank ≤ 14).
  - The proposition states only the first half. If the 18 forms had rank 15, it would still hold,
    with every solution zero.
  - The second half, that R7 itself makes all 18 forms vanish, is not in L011. It sits only in
    L003's extra slack conjunct. Therefore L011 is weaker than its row.
- **L012** has the same reading for R8, with its 15 forms (`A:E`, `B:E` and the others in I006's
  ray-II list, each matched). The rank is 14 and the representative is annihilated.
- **A faithful statement** adds a conjunct that the printed representative satisfies every
  hypothesis form (for example, each form evaluated at the typed vector is 0). The alternative is
  to re-register the row without "(rank 14)", saying instead that the forms force proportionality,
  that is, rank at least 14.
- **If the director reads "(rank 14)" as a gloss** rather than an assertion, I found no other
  difference in L011 or L012.

#### L018: stronger by an exact-margin conjunct; the link is comment-only

- **Sealed proposition.** The proposition is three closed numeral facts:
  - `1000·(23 − 2) − 358 = 20642`
  - `20642 − (1000/5)·(4·25 + 1) = 442`
  - `0 < 442`
  Here `1000/5` is integer division, exactly 200 here.
- **The link to the source is checked.** The docstring is the only place that ties 23, 2 and 358
  to J, t and N. I checked them against I004, "Exact input entropies": "Hence g ≤ 1−q, t ≤ 2,
  J_ρ ≥ k−2, and N ≤ 14k+8. At k = 25 the first E1 budget now requires
  J₀/n ≥ J_ρ − t − ηN ≥ 23 − 2 − 358/1000 = 20.642 > 101/5". The ceiling (4k+1)/5 is I004 (2).
- **The closed form is equivalent to the bounded one.** J − t − ηN is monotone in each input (with
  N, η ≥ 0). Therefore the first conjunct at the extreme values is equivalent to "every J ≥ 23,
  t ≤ 2, N ≤ 358, η ≤ 1/1000 gives at least 20.642". The ×1000 multiplier is applied to every
  term.
- **The difference.** The second conjunct fixes the exact margin, 0.442 per copy. The row says
  only "above the ceiling". The margin is true (21000 − 358 = 20642, and 20642 − 20200 = 442), but
  it is a value the row does not state. Therefore the statement is stronger.
- **A faithful statement** is `1000·(23 − 2) − 358 = 20642 ∧ (1000/5)·(4·25+1) < 20642`.
- **If an exact margin of the row's own comparison is not counted as an extra value,** I found no
  other difference.

#### L019: stronger by an exact-margin conjunct; the comment-only bounds check out

- **Sealed proposition.** With `d = 2^61`:
  - `scaledGap = 5·(lowerJ − 5·upperT) − 245·d`, where `lowerJ = 59d + 2` and `upperT = 2d − 2`.
    It must satisfy `scaledGap = 60 ∧ 0 < scaledGap`.
  - For every k in 1..60 (`List.range 60` shifted by one), `scaledUpperGap k < 0`, where
    `scaledUpperGap k = 5·((k−2)·2^k + 3 − 5·(2·2^k − 4)) − (4k+1)·2^k`.
  - Expanded, `scaledGap = 245d + 60 − 245d = 60` and `scaledUpperGap k = (k − 61)·2^k + 115`.
    Its maximum on 1..60 is −5, at k = 1 (checked).
- **The multiplier.** It is 5d. The integer expressions are 5d·[J − 5t − (4k+1)/5] with each bound
  substituted, and every term carries the factor.
- **The comment-only bounds, checked against I004 as the review asked.**
  - I004 gives `J_ρ = k − 1 + q − g`, `g = 2 − 2q − a` and `t = 2g`, with `q = 1/d` and
    `a = h₂((1+q)/2)`. So `J = k − 3 + 3q + a` and `t = 4 − 4q − 2a`.
  - I004 also says "By concavity along the chord from 1/2 to 1, 1−q ≤ a ≤ 1". I004's attack (§1i)
    checks the chord bound `h₂(p) ≥ 2(1−p)` on [1/2, 1].
  - With a = 1 − q: J ≥ k − 2 + 2q and t ≤ 2 − 2q. These are the values used at k = 61.
  - With a = 1: J ≤ k − 2 + 3q and t ≥ 2 − 4q. These are the values used for k ≤ 60.
  - The signs pair correctly: the lower J goes with the upper t, and the reverse. Each pair comes
    from one end of the same interval for a. Because J − 5t = k − 23 + 23q + 11a is linear in a,
    the two integer facts are exactly the comparison at both ends of the a-interval.
  - So the proposition, the closed forms and the chord bound together give the row. The closed
    forms and the chord bound are the analytic inputs that the lab leaves in words.
- **Independent check.** `check_values.py` evaluates J − 5t − (4k+1)/5 for the exact family with
  90-digit `Decimal` logarithms. The first positive k with a positive value is 61 (+9.97·10⁻¹⁸).
  At k = 60 the value is −0.2.
- **The difference.** The conjunct `scaledGap = 60` fixes an exact value of the scaled lower bound
  at k = 61. The row states only the strict comparison. The value is true, but it is a value the
  row does not state. Therefore the statement is stronger.
- **A faithful statement** keeps `0 < scaledGap` and the 1..60 conjunct, and drops `scaledGap = 60`.
- **Reading "corrects" and "repaired" as "proposes":** the proposition says nothing about I004's
  62, so it fits that reading.
- **If an exact margin is not counted as an extra value,** I found no other difference. On that
  reading, L019 states the row.

#### My rulings on the review's readings

- **L019, "bounds in comments only".** True. I checked those bounds against I004 (above), and they
  hold. My difference is a separate one: the exact-margin conjunct.
- **L017, "assumes the recurrence for every natural j, where the row needs j < K".** It is true as a
  description of the form, but it is **not a difference in content**. The proposition quantifies
  over every `a : Nat → Int`, and the conclusion at `k` reads `a` only at 0 and k.
  - **The row implies the proposition.** For each k, only the steps j < k are summed.
  - **The proposition implies the row.** Take a sequence that satisfies the steps only for j < K.
    Define `a′ = a` up to K and `a′(j+1) = a′(j) + ing + b + j·s` for j ≥ K. Every step then holds
    for every j, with slack 0 beyond K. Apply the proposition at k = K. Since `a′ 0 = a 0` and
    `a′ K = a K`, the conclusion is the row's.
  - So a use that has only K steps can always supply the stronger-looking hypothesis. The
    multiplier 2 is applied to every term: `2(a₀ − a_k + k·Ing + k·b) + k(ks) − ks` is
    2·[k·Ing + a₀ − a_k + kb + k(k−1)s/2].
  - k = 0 is included and trivial (the empty sum), as the row's fidelity column says.
  - Therefore I affirm L017. This affirmation rests on the two-line argument above, which is not in
    Lean.
- **L003, L004 and L013, "require values their rows do not state".** Confirmed. The exact extra
  values are listed above, and all of them are true.

### 3. The claims that affirm: what was expanded and checked

- **L001.**
  - stepNow − stepNext = I(A:B∣E) − I(A:B∣CE).
  - The other defect terms: learnB = I(E:B∣A), learnA = I(E:A∣B), jointCost = I(E:CD∣AB),
    costC = I(E:C∣AB) and costD = I(E:D∣AB). Together these are 𝔇 of I003 (E2).
  - The right side is I(E:AB∣CD), I(C:D∣E), I(A:B∣DE), I(C:E∣A), I(C:E∣B), I(D:E∣A) and
    I(D:E∣B): the seven SSA terms of (E2), in the same order.
  - Residual zero over the free symbols.
- **L002.**
  - Left side: I(A:C∣E) − I(A:C∣BE), I(E:C∣A), I(E:A∣C), I(E:BD∣AC), I(E:B∣AC) and I(E:D∣AC).
  - Right side: I(A:B∣DE), I(A:E∣CD), I(B:E∣A), I(B:E∣C), I(C:D∣E), I(C:E∣ABD), I(D:E∣A) and
    I(D:E∣B).
  - Term for term, this is I006 (E_AC) with W = E. Unit weights throughout; residual zero.
- **L005.**
  - j = M − x is J₀ with C = Z₀, and the two step terms are I(A:B∣E) and I(A:B∣CE).
  - The right side is I(C:E) − I(C:E∣A) − I(C:E∣B) + I(C:E∣AB). This is I001 (6) with X, Y, W =
    A, B, E.
  - Residual zero.
- **L006.**
  - Left side: Ing + I(A:B∣E) − I(A:B∣CE) + I(E:A∣B) + I(E:B∣A) + 3·I(E:CD∣AB).
  - The ten right-hand CMIs (for example `bwACD = I(B:E∣ACD)` and `dwABC = I(D:E∣ABC)`) are exactly
    the list in I006 Attack §6.
  - Residual zero.
- **L007.**
  - kr = I(C:D), S(K∣XY) = ABC − AB, and J(X,Y,R) = I(A:B) − I(A:B∣D).
  - The right side is I(C:D∣A), I(C:D∣B), I(A:B∣CD), S(K∣XYR) = ABCD − ABD, and −I(A:B∣C).
  - This is I004 (6) with its stated extra term −I(X:Y∣K). Residual zero.
- **L008.**
  - The left side is 𝔇 (the same seven lets as L001) − (M − x) + I(C:E).
  - The right side is I(C:E∣A), I(C:E∣B), I(E:B∣A), I(E:A∣B), I(E:CD∣AB) and I(E:D∣AB). These
    are exactly the six terms of the I003 Attack §1 display after moving J(A,B,C) − I(C:Z) to
    the left.
  - Residual zero.
- **L009.** `cAB = I(C:AB)`. The equation is I002 Proposition 4's
  `Ing = d₁ + d₂ + I(C:D) + I(A:B∣D) − I(C:AB)` rearranged. Residual zero.
- **L010.**
  - The hypotheses are A = BCD, B = ACD, C = ABD, D = ABC, AB = CD, AC = BD and BC = AD: every
    complementary proper pair once.
  - The conclusion is Ing = x + I(C:D∣A), as in I003 Attack §1, "Implication versus equivalence".
  - The residual lies in the span of the seven equalities (rank test). ABCD = 0 is not needed and
    does not occur, so leaving it out changes nothing.
- **L014.**
  - With r = m − 1, `twiceMF` = 2mIng + 2M + (2m + 11mr)t = 2mFₘ, for Fₘ = Ing + M/m + [1 + 11(m−1)/2]t
    (I001 (5); I006 Attack §6 item 8 gives the same).
  - `twiceRG` = 2rIng + 2x + (mr + 10r² + 2r + 2)t = 2(m−1)Gₘ, for I006 P6's Gₘ.
  - The right side is 2(y + z + 5(m−1)t), and the hypothesis `2 ≤ m` matches the row.
  - Checked exactly against the source definitions for m = 2..39, on the unit and zero entropy
    vectors (enough for a polynomial of degree ≤ 2 in m that is linear in the entropies), plus
    random points.
- **L015.**
  - twiceF = 2Ing + M + 13t, which is 2F₂ by I006's definition (F₂ = Ing + M/2 + 13t/2), and
    zy = Ing + x + t.
  - Matches I006 Theorem 1's "2·F₂ = ZY + y + z + 12·t". Residual zero.
- **L016.**
  - With A, B, C, D, E = X, Y, Z₀, source E, Z*:
    - u = conditionalInfo ABCE ABCD ABC ABCDE = I(Z*:E∣XYZ₀) = U.
    - tcAll = Σ_{i≥1} S(Zᵢ∣XY) + S(Z₀∣XY) − S(Z₀Z*∣XY) = T.
    - jointCost = I(Z*:Z₀E∣XY).
    - tcExtras = Σ_{i≥1} S(Zᵢ∣XY) − S(Z*∣XY) = TC(Z*∣XY).
  - This matches I005 Proposition B(b) and I001's definitions of T and U. The single free
    integer for Σ_{i≥1} S(Zᵢ∣XY) is sound because the sum appears only in that form.
  - Residual zero.
- **L017.** Expanded and ruled on in §2 ("My rulings").
  - The step is `0 ≤ ing + a j − a (j+1) + b + j·s`. That is I006's (♣) with b = 0,
    s = d₂ + x, and I003's (♣) with s = d₁ + d₂. Reindexed at the first copy, it gives b = s, as
    the row says.
  - `summed` equals 2·Σ_{j<k} step_j, checked on random integers.
- **L020.**
  - The atoms (0,4), (12,2), (9,6), (13,3), (2,3) and (6,6) are I001's strings 0000, 0011, 1001,
    1011, 0100 and 0110 in A = bit 1 order, with weights ×24 at e = 1/8: q = 1/4, r = 2/3,
    u = 1/6, v = 1/12, giving (4, 2, 6, 3, 3, 6).
  - With f(G) = ∏ n^n over the cells, 24·S(G) = 24·log 24 − log f(G). The Ing coefficients sum to
    0, so 2^(24 Ing) = f(A)f(B)f(ABC)f(ABD)f(CD) / [f(AB)f(AC)f(BC)f(AD)f(BD)]. These are the
    file's masks {1, 2, 7, 11, 12} over {3, 5, 6, 9, 10}.
  - d₁ = 0 is f(B)f(ABC) = f(AB)f(BC), which is `factor 2 * factor 7 = factor 3 * factor 6`.
  - All three conjuncts hold (exact integers). The counts-to-entropy step is a definition-level
    identity that I did by hand. It appears in the file only as a comment.
- **L021.**
  - With x = y = z = 0, Ing = −I(A:B), so 2^(4 Ing) = f(A)f(B) / (4⁴·f(AB)).
  - The typed counts are A (3,1), B (1,3) and AB (1,2,1). They match I005 Attack §1: AB
    probabilities 1/4, 1/2, 1/4 on 00, 01, 11, so A = 0 with probability 3/4 and B = 1 with
    probability 3/4.
  - 27·27/1024 = 729/1024. The condition x = y = z = 0 is the row's stated condition, which the
    source establishes for the witness.
- **L022.**
  - The hypotheses are I003 Attack §1's entropies multiplied by d, with unit = d and bits = dm:
    - A = B = ACD = BCD = dm
    - AB = CD = dm + d − 1
    - the other six pairs, and ABC and ABD, = dm + d
    - ABCD = 0
    The triples come from purity.
  - The conclusions are d·(Ing, J, d₁, d₂, N) = (2d, dm − d + 1, d − 1, d − 1, 14dm + 10d − 2).
    This is the row times d, and every term carries the factor.
  - Quantifying over all integer (unit, bits) is no stronger in content. Everything is linear in
    the two parameters, so it agrees with the row's family. Checked on random integers.
- **L023.**
  - Left side: I(C:D) + I(A:B∣D) + I(E:A∣B) + I(E:B∣A) + 2·I(E:CD∣AB) − I(C:E), with A, B, C, D, E
    = X, Y, Z₀, side information, W. This is the slack of I001 (7) with L = I(W:Z₀E∣XY), as the
    row says.
  - The six right-hand CMIs are exactly the terms that I001 Attack §1a, rows 6–11, drop:
    - I(Z₀:E∣W) (row 7, I(C:WE) step)
    - I(XY:W∣Z₀E) (row 7, I(CXY:W∣E) step)
    - I(X:Y∣EW) (row 11)
    - I(W:E∣Y) and I(W:E∣X) (row 9 and its mirror)
    - I(W:Z₀∣XYE) (row 10)
  - Residual zero.
- **L024.** I(A:B) − I(A:B∣C) = I(A:C) − d₁ = I(B:C) − d₂. Both residuals are zero. This is the
  identity that I006 C3 cites, with its mirror.

### 4. The writer's findings F01 to F11

These are leads, read only as far as the idea files allow.

| Finding | Reading | Passage and reason |
| --- | --- | --- |
| F01 | confirmed | I002 Route 1 says the residual is −I(U:CD∣AB) − I(U:D∣AB) − I(U:C∣AB). I002's own attack ("Lemma 1 and the data-processing step", row "Script-residual description") says: "The residual is −M **only after omitting +M from the left**. For the printed identity it is zero." The counter-instance checks: C = U one fair bit, A, B, D constant, costs 1, 1, 0 |
| F02 | confirmed | I002 Route 1 says "Every term is a conditional mutual information". I002's attack, row "“Every term” and the virtual W", says "t is a difference of CMIs and can have either sign". The counter-instance checks: I(A:B∣U) = 0 and I(A:B∣UC) = 1, so t(U) = −1 |
| F03 | confirmed | I004 Attack §1j: "The exact smallest k is 21 (c=1), 31 (c=2) and 62 (c=5)". The exact family gives 61 at c = 5: lower bound 60/(5d) > 0 at k = 61, and 5d·gap ≤ (k−61)2^k + 115 ≤ −5 for k ≤ 60. The 90-digit evaluation also gives 61. The values for c = 1 and 2 (21, 31) agree with the same formulas. η = 1/(1000d) works because N ≤ 14·61 + 8 = 862 |
| F04 | confirmed, as wording | I005 Verdict: "identical copies, every hidden label and every unprocessed E1 replica cost at least (m−1)·n·S(C\|AB)". Read as the label's own cost κ, this contradicts Proposition B(a) (κ ≥ n·S(K∣AB), with equality at L = K). I005's attack §5 says the same: "The minimum hidden-label cost κ itself is n(wh+1/d), while the replica cost T+U has the additional factor m−1". Read as the replica families built from each label, the sentence holds |
| F05 | confirmed | I005 Attack §4 already says this: "A uniform random C independent of a fixed pure ABD already separates the two costs". Its verdict marks "Block purity forces identical-copy cost or forces processing" refuted. The numbers check: T + U = 0 for an independent fair replica, 1 for an identical copy |
| F06 | confirmed | I005 Attack §1: Ing = 3/2 − 2h₂(1/4) < 0 on a block-pure state. 4·Ing = 6·log₂3 − 10, so 2^(4 Ing) = 729/1024 (also L021) |
| F07 | refuted as a correction | The finding's reading is that I003 Attack §5 reports the identity before Ligthart's (3.24) as balancing. In fact §5, refinement 1, says the opposite: "Its left side minus its right side is I(C:E\|AB). Adding that term to the right gives an identity for arbitrary states". The record already holds the finding's conclusion. The counter-instance itself is correct (C = E a fair bit, A, B, D constant: residual 1). The printed display in the thesis is outside the repository, so I cannot decide anything about it beyond what I003 reports |
| F08 | cannot decide | Both I006 texts agree: section 3, Proposition 5's note, and Attack §5 ("In Majenz's printed (2.15) that term is absent. At the pure four-qubit GHZ state the printed left-hand side is −1 and the original is zero"). Deciding it needs the external displays, the thesis (2.15) and the original (46), which are not in the repository. The finding says it did not fetch them either |
| F09 | confirmed | I005 Attack §3, "H3 set comparison — fails", gives the same Bell-pair example and the corrected inclusion 𝒞_H(K) ∩ 𝒞 ⊊ 𝒞. S(C∣D) = 0 − 1 = −1 checks |
| F10 | confirmed | I004 Attack §5: "Ψ_k contributes I(A:B)/m ≈ k/m of slack to F_m, which grows faster than the E1 gap ≈ (k−21)/5". The slopes are 1/m and 1/5, so "faster" needs m < 5 (equal slopes at m = 5). The finding's m = 6, k = 210 check holds: 35 < 189/5. This removes the comparison as an argument for m ≥ 5; it does not decide whether tensoring reaches F_m < 0 |
| F11 | confirmed | I005 Verdict deduces E1 on 𝒞_H(K). I005 Attack §3 already restricts it ("restrict the deduction to K≤1, or directly to κ≤t"), with its own example (w = 3, q = 0.2). The finding's numbers check, in sixteenths at w = 4, h₂(q) = 1/2: κ_min = wh + 1/d = 33, t = 2(1 − 1/d) = 30, κ ≤ 2t, and at n = 1, m = 2 the minimum replica cost 33 exceeds 30 + 16ηN for small η |

## lab-5 fidelity reading, second part: the seven replacement statements

- **What this is:** the fidelity reading of the replacements `L025` to `L031`. Each one replaces,
  in order, a statement that the first reading (`reading.md`) found to differ: `L003`, `L004`,
  `L011`, `L012`, `L013`, `L018` and `L019`.
- **The row each is read against:** the registered row of the old id. That is its "Claim in lab
  notation" cell in `docs/labs/lab-5.md`, which is unchanged.
- **Reader:** the same Claude model (Anthropic) that made the first reading. It did not write the
  replacements.
- **As of:** 2026-12-03. The files read are the replacement folders `claims/L025/` to `claims/L031/`,
  which are not yet in the repository.
- **Method:** each new `Statement.lean` was compared line by line against the frozen old one, to
  see exactly what changed and to confirm that nothing else moved. The changed claims were then
  read against the row.
- **Computation:** values were recomputed with the first reading's `check_values.py`, using
  integer arithmetic only. No Lean, `lake` or other checker was run.

### 1. Verdicts

**7 affirms · 0 differs · 0 cannot decide.**

| New id | Replaces the row of | SHA-256 of the `Statement.lean` read | Verdict | Why, in one line |
| --- | --- | --- | --- | --- |
| `L025` | `L003` | `3e55b41158c05e1a27d79e49881e1c0b9c8b2ce37555acb454b562fedfd27f9b` | affirms | basic inequalities and exactly the 12 values the row names (F₂ as 2F₂); I(A:C) and the slack list are gone |
| `L026` | `L004` | `26d8e80bab524471d8e8a25a4ca79ece7f0c6d1bed470d5ae67f6ac5878567ea` | affirms | the same change as L025, for R8 |
| `L027` | `L011` | `21a61eb33f60353566fa3f609c2b6d04655eb45cd0ac15e14d54a509edaec299` | affirms | adds a nonzero R7 that satisfies all 18 forms, which with the old implication is rank exactly 14 |
| `L028` | `L012` | `c335984f4af16157c71ec99a0abd59200bd93aa4daaacc24c2cc5036b0837fca` | affirms | the same change as L027, for R8 and its 15 forms |
| `L029` | `L013` | `39bda5696d18175a18124be90b43400d685c933f6d378d2d76089d4a184af6ba` | affirms | basic inequalities and exactly the row's seven values: M, x, y, z, d₁, d₂, Ing |
| `L030` | `L018` | `25ea5f86e2de58bb6eadebff7cbdadc6b2bdb4d18ae6f6521bbae168410b3946` | affirms | the margin conjunct is replaced by the strict comparison 20200 < 20642 |
| `L031` | `L019` | `316ffc2b812e027e69d651e8f1ffd25d5427bd0f545517557c77d413f8984c08` | affirms | only `scaledGap = 60` was removed; the strict comparison at 61 and the 1..60 conjunct are unchanged |

**On the count for L013: the writer is right.** The row names seven values: x, d₂, y, z, d₁, M
and Ing. My first reading said "the six profile entries that the row names", which miscounted by
leaving out Ing (the row's "hence Ing = −2"). L029 keeps all seven, and it is right to.

### 2. What was checked, claim by claim

#### L025, the row of L003, and L026, the row of L004

**What the diff changed.** Exactly four things:

1. The profile list drops its `ac` entry.
2. The typed list drops the matching `2`.
3. The `slacks = [...]` conjunct is gone.
4. The docstring changed.

**What did not move.** The `entropy` tables are byte-for-byte unchanged. So are `passesBasic`,
the `let` formulas, the 13→12 entry order apart from `ac`, and the row text in the docstring.
`let ac` remains, but only as an input to R₂ = `2·ing + ac + d₂ + x`. It is no longer a stated
value.

**The sealed proposition now.** It is `passesBasic = true ∧ profile = [N, M, x, y, z, d₁, d₂, Ing, 2F₂, ZY, ZY₈, R₂]`.
- L025 requires `[46, 2, 0, 0, 0, 0, 0, −2, −2, −2, −2, −2]`.
- L026 requires `[60, 2, 0, 0, 0, 0, 0, −2, −2, −2, −2, −2]`.

These are the row's twelve values one for one. F₂ = −1 appears as 2F₂ = −2, with the multiplier
stated and applied. All twelve values and `passesBasic` were recomputed and are true. As found in
the first reading, the typed tables are the survey's R7 and R8.

**Unused definitions.** `purified`, `elemental` and `slacks` are still defined in both files, but
`Claim` does not use them, so they add nothing to the proposition.

#### L027, the row of L011, and L028, the row of L012

**What the diff changed.**
- The 18 (L028: 15) hypotheses moved into a definition, `activeFormsVanish`. Its text is the old
  hypotheses form by form, with `→` replaced by `∧`. Its parameters are in mask order, the same
  order as the `∀` binder.
- Two conjuncts were added in front: `rayABCD ≠ 0` and `activeFormsVanish (typed ray) rayABCD`,
  with `rayABCD = 2`.
- The 14 proportionality conclusions are unchanged.

**Parsing.** The proposition reads `2 ≠ 0 ∧ forms(r) ∧ ∀ S, forms(S) → (14 equations)`, because
`∀` extends to the end and `→` binds looser than `∧`.

**The typed ray matches.**
- L027 types `3 3 4 2 3 3 4 2 3 3 4 4 3 3 2`. This is R7 in mask order, the same vector as
  L003's table.
- L028 types `3 3 4 3 4 4 5 3 4 4 5 6 5 5 2`, which is R8.

**Why this states the row.**
- **The witness conjuncts.** All 18 (15) forms vanish at the typed ray, which I recomputed. Its
  ABCD coordinate is nonzero, so the ray is a nonzero vector in the solution space. That gives
  rank ≤ 14.
- **The implication** puts every solution on the line through the ray. That gives rank ≥ 14.
- **Together:** rank exactly 14, and the forms force proportionality to the printed
  representative, which is the row.
- **Check:** exact rational row reduction gives rank 14 for both lists.
- **`rayABCD ≠ 0`** is not an extra value. It is what makes the witness a nonzero point. It is
  needed for "rank 14", and "proportional to its printed representative" already implies it.

#### L029, the row of L013

**What the diff changed.**
- The profile now returns `[M, x, y, z, d₁, d₂, Ing]`.
- The unused `let`s `t`, `ac` and `size` were removed.
- The typed list is `[2, 0, 0, 0, 1, 0, −2]`.
- The docstring changed.

**What did not move.** The `entropy` table (I006's `w` in mask order) and `passesBasic` are
unchanged.

**Why this states the row.** It states the row's basic inequalities and its seven values: x = 0,
d₂ = 0, y = 0, z = 0, d₁ = 1, M = 2 and Ing = −2. There is nothing more and nothing less. All
values were recomputed and are true.

#### L030, the row of L018

**What the diff changed.** The conjuncts `20642 − (1000/5)·(4·25+1) = 442` and `0 < 442` became
the single conjunct `(1000/5)·(4·25+1) < 20642`. The docstring changed. The first conjunct,
`1000·(23 − 2) − 358 = 20642`, is unchanged.

**Why this states the row.**
- Both sides are in units of 1/1000 bit per copy, and `1000/5` is exactly 200 here.
- The first conjunct is the row's "requires at least 20.642" (J − t − ηN at the extreme inputs).
  The second is "above the ceiling 101/5": 20200 < 20642, which is true. No margin value remains.
- As in the first reading, the inputs J ≥ 23, t ≤ 2, N ≤ 358 and the ceiling (4k+1)/5 appear only
  in the docstring. They match I004, "Exact input entropies". By monotonicity, the statement at
  the extreme values is equivalent to the bounded statement.

#### L031, the row of L019

**What the diff changed.** It removed `scaledGap = 60 ∧` and changed the docstring. `scaledUpperGap`,
`d = 2^61`, `lowerJ = 59d + 2`, `upperT = 2d − 2` and the 1..60 conjunct are unchanged.

**Why this states the row.**
- What remains is `0 < scaledGap`, which is J − 5t > (4k+1)/5 at k = 61 under the chord bounds,
  scaled by 5d. scaledGap is 60, which is positive.
- The 1..60 conjunct says each `scaledUpperGap k = (k − 61)·2^k + 115` is negative. That is
  "no earlier positive k" under the opposite bounds; the maximum is −5.
- The bounds tying these expressions to I004's J and t appear only in comments. The first reading
  checked them against I004: J = k − 3 + 3q + a, t = 4 − 4q − 2a, and 1 − q ≤ a ≤ 1. The 90-digit
  evaluation of the exact family also gives 61.
- Read with "corrects" and "repaired" as "proposes", it states the row.

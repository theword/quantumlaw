# lab-5: the finite claims

- **What this page is:** the register of the 24 finite claims of `lab-5`, as written by the model
  that drafted their Lean packages, with the hash of each frozen statement. The lab's own record
  of this lab (question, rules, forecasts, results) is in `experiments.md`.
- **Written by:** a Codex model, alone, on 2026-12-03, from `ideas/I001.md` to `I006.md` and the
  executive summary. It was told not to run Lean, and it reports that it did not. Its text below
  is unedited apart from the links to the packages, the heading levels and the hash column.
- **State of every claim on this page:** `proposed`. Nothing here has been compiled, checked by a
  referee or read by a second model. The section "Finite findings with counter-instances" holds
  that model's readings of the idea files. They are leads to be confirmed or refuted by a model
  that did not write them, and none of them is a result.
- **How to read a row:** the dated amendments under `lab-5` in `experiments.md` govern. In
  particular, where a row says "corrects" or "repaired", read "proposes".
- **Packages:** `lean/finite/L001/` to `L024/`, two files each (`Statement.lean`, `Proof.lean`),
  under the contract in `docs/contracts/claim-package.md`.
- **2026-12-04, dated note:** the lines above describe this page when it was registered. Since
  then all 31 packages (`L001` to `L031`) have a referee's verdict, and every one is `proven`.
  The verdicts, and which statement satisfies which row, are in `experiments.md` ("The referee's
  verdicts, 2026-12-04"). The 24 statements that satisfy rows are at the level "statement read
  by a model, not approved by a person". The other seven (`L003`, `L004`, `L011`, `L012`, `L013`,
  `L018`, `L019`) have no approval level, and their verdicts count for nothing. The findings `F01` to `F11` are still proposals.

## The register, as written

**24 proposed packages · 11 certificates · 8 arithmetic claims · 5 identities.** These are candidates for registration. No Lean process, compilation, test, freeze or referee run was performed.

Read the rows in priority order. The first two are the algebraic inputs to the two copy directions. The next two say exactly what a universal bound must rule out. A certificate exhibits a decomposition, a combination of recurrence inequalities, or a combination of active equations. For SSA certificates, positivity follows when the named CMIs are nonnegative. The sealed equality holds even for arbitrary signed integer coordinates.

The mask order is `A B AB C AC BC ABC D AD BD ABD CD ACD BCD ABCD`. A fifth independent helper has bit 16. Only the elemental ray forms use bit 16 for a *purifier* and replace each group containing it by its complement. The closed four-party witnesses use the printed Linden–Winter representatives. Complementing the five-party singles and pairs in the survey gives the same entries in mask order.

Write `M = I(A:B)`, `x = I(A:B∣C)`, `y = I(A:B∣D)`, `z = I(C:D)`, `d₁ = I(A:C∣B)`, `d₂ = I(B:C∣A)`, `t = d₁+d₂`, `J = M−x`, and `Ing = x+y+z−M`. Here `N` sums all 15 coordinates, `ZY = Ing+x+t`, `ZY₈ = Ing+x+8t`, and `2F₂ = 2Ing+M+13t`. The slack `R₂` in a ray profile is I006's pivot-AC inequality at replica count two. The cone membership field evaluates *both* basic forms for *each* of the 256 ordered mask pairs.

| Rank | ID | Kind | Claim in lab notation | Source | What rests on it | Source fidelity | Statement SHA-256 (first 16) |
| ---: | --- | --- | --- | --- | --- | --- | --- |
| 1 | [L001](../../lean/finite/L001/Statement.lean) | certificate | Ing + 𝔇 is the sum of the seven SSA terms of (E2). | ideas/I003.md, Route 1 (E2); ideas/I002.md, Lemma 1 and Attack §2; ideas/I005.md, Route 1 | The telescoping bounds on the AB cut and the hidden-label bound H. | Exact; cancelling the two repeated CMIs in I002 recovers I003 verbatim. | `09c9a6d24511e170…` |
| 2 | [L002](../../lean/finite/L002/Statement.lean) | certificate | Ing + [I(A:C∣W) − I(A:C∣BW)] and the five helper costs equal eight unit-weight CMIs (E_AC). | ideas/I006.md, Route 1, Lemma A and Attack §1 | The alternate pivot, the x = 0 face bound and Zhang–Yeung on the three faces. | Exact; the attack identifies Ligthart (3.40) after relabelling. | `dde5c742d8e7f0f0…` |
| 3 | [L003](../../lean/finite/L003/Statement.lean) | arithmetic | R7 satisfies all basic inequalities; N = 46, M = 2, x = y = z = d₁ = d₂ = 0, Ing = −2, F₂ = −1 and ZY = ZY₈ = R₂ = −2. | ideas/I006.md, Proposition 7 and Attack §§4,7; docs/labs/executive-summary.md, What is decided | Both the zero-defect target and universal F₂ ≥ 0 would exclude this representative. The 40 slacks identify its active rows for P7. | Exact; converted the published coordinate order to mask order. | `8670ba5459f71239…` |
| 4 | [L004](../../lean/finite/L004/Statement.lean) | arithmetic | R8 satisfies all basic inequalities; N = 60, M = 2, x = y = z = d₁ = d₂ = 0, Ing = −2, F₂ = −1 and ZY = ZY₈ = R₂ = −2. | ideas/I006.md, Proposition 7 and Attack §§4,7; docs/labs/executive-summary.md, What is decided | Both the zero-defect target and universal F₂ ≥ 0 would exclude this representative. The 40 slacks identify its active rows for P7. | Exact; converted the published coordinate order to mask order. | `d91314aeddd5925e…` |
| 5 | [L017](../../lean/finite/L017/Statement.lean) | certificate | Summing K replica steps with charge b + js gives K·Ing + a₀ − a_K + Kb + K(K−1)s/2 ≥ 0. | ideas/I003.md, Theorem 1 steps 2–3; ideas/I002.md, Attack §2, A stronger conclusion; ideas/I006.md, Theorem 1 | One certificate gives both endpoint choices of the Matúš families. Reindexing at the first copy gives b=s and a₀ equal to the first CMI. | Derived from the stated per-step recurrence. The empty sum extends the same algebra to K=0. | `cd7b58bfdf7e47f7…` |
| 6 | [L006](../../lean/finite/L006/Statement.lean) | certificate | Q = Ing + I(A:B∣W) − I(A:B∣CW) + I(W:A∣B) + I(W:B∣A) + 3I(W:CD∣AB) is the sum of ten CMIs. | ideas/I006.md, Attack §6, ten-CMI certificate | The per-step bound used for P6 before summing from k = 1. | Exact | `7cb52f63edba2818…` |
| 7 | [L007](../../lean/finite/L007/Statement.lean) | identity | I(K:R) + S(K∣XY) − J(X,Y,R) equals I(K:R∣X) + I(K:R∣Y) + I(X:Y∣KR) + S(K∣XYR) − I(X:Y∣K). | ideas/I004.md, What the replica must carry (6) and Attack §1f | A product conditional on K cancels the last term. Classicality of K supplies the conditional-entropy sign in the replica obstruction. | Exact | `a33027438742d231…` |
| 8 | [L011](../../lean/finite/L011/Statement.lean) | certificate | The 18 active rows of R7 force every coordinate to be proportional to its printed representative (rank 14). | ideas/I006.md, Proposition 7, active list and Attack §7 | The zero set of the active penalty lies on one line. The ray evaluation supplies a nonzero kernel vector. | Exact rank in kernel form; integer row combinations clear each elimination denominator. | `0d25754e8ba84585…` |
| 9 | [L012](../../lean/finite/L012/Statement.lean) | certificate | The 15 active rows of R8 force every coordinate to be proportional to its printed representative (rank 14). | ideas/I006.md, Proposition 7, active list and Attack §7 | The zero set of the active penalty lies on one line. The ray evaluation supplies a nonzero kernel vector. | Exact rank in kernel form; integer row combinations clear each elimination denominator. | `4c21ac12bb6de3e1…` |
| 10 | [L009](../../lean/finite/L009/Statement.lean) | identity | I(C:AB) − I(C:D) − I(A:B∣D) = d₁ + d₂ − Ing. | ideas/I002.md, Proposition 4; docs/labs/experiments.md, T1 | Translates the common-information gap to the two-defect stability target. | Exact | `dc4dc5843d503c21…` |
| 11 | [L013](../../lean/finite/L013/Statement.lean) | arithmetic | The C4 witness w satisfies every SSA and WM inequality, x = d₂ = y = z = 0, d₁ = 1 and M = 2, hence Ing = −2. | ideas/I006.md, Proposition 5 and Attack §5 | Independence of C4 from the basic cone. The other constrained implications require separate enumeration. | Exact; converted the published coordinate order to mask order. | `5542d4b8f1327b43…` |
| 12 | [L005](../../lean/finite/L005/Statement.lean) | identity | J − [I(A:B∣W) − I(A:B∣CW)] = I(C:W) − I(C:W∣A) − I(C:W∣B) + I(C:W∣AB). | ideas/I001.md, The replica inequality (6) and Attack §1a | The interaction-information step of the replica estimate (3). | Exact | `0dd5634939532b70…` |
| 13 | [L014](../../lean/finite/L014/Statement.lean) | certificate | mFₘ − (m−1)Gₘ = y + z + 5(m−1)t for every integer m ≥ 2. | ideas/I006.md, Proposition 6 and Attack §6(8); ideas/I001.md, Route 5 (5) | Compares the two necessary conditions at every replica count. At m = 2 this is 2F₂ = ZY₈ + y + z + 5t. | Exact; Fₘ follows I001 (5), and Gₘ is defined only for m ≥ 2. | `3dae6ff694579a8b…` |
| 14 | [L008](../../lean/finite/L008/Statement.lean) | certificate | 𝔇 − J + I(C:Z) equals six nonnegative unit-weight CMIs under SSA. | ideas/I003.md, Attack §1, What small defect requires | Q2 and Q3 force the helper to retain co-information on the purified locking example. | Exact | `6bce5a45f1aa77f7…` |
| 15 | [L010](../../lean/finite/L010/Statement.lean) | certificate | On complementary four-party coordinates, Ing = I(A:B∣C) + I(C:D∣A). | ideas/I003.md, Attack §1, Implication versus equivalence; ideas/I005.md, Attack §1 | All globally pure inputs pass Ingleton by SSA. The block-pure conjecture changes this hypothesis. | Exact | `9cedeecda8761512…` |
| 16 | [L016](../../lean/finite/L016/Statement.lean) | identity | T + U = I(Z*:Z₀E∣XY) + TC(Z*∣XY). | ideas/I005.md, Proposition B(b) and Attack §4 | Shows why dephasing Z₀ can only reduce the total cost in the block-pure obstruction. | Exact | `07fbc344116054ab…` |
| 17 | [L018](../../lean/finite/L018/Statement.lean) | arithmetic | At k = 25 and η ≤ 1/1000 the first budget requires at least 20.642 per copy, above the ceiling 101/5. | ideas/I004.md, Exact input entropies and Attack §§1i,2 | The finite last step ruling out E1 for every block length on this input. | Exact | `8aee9edec3a10cc1…` |
| 18 | [L019](../../lean/finite/L019/Statement.lean) | arithmetic | At c=5, k=61 is the first positive integer with J−5t>(4k+1)/5. | ideas/I004.md, Attack §1j, §3 and Verdict | Corrects the threshold at which the two budgets conflict for sufficiently small η. | Repaired. Keeping 1/d proves strict separation at 61. The opposite bound excludes every earlier k. | `5c47739d2289cf01…` |
| 19 | [L015](../../lean/finite/L015/Statement.lean) | certificate | 2F₂ = ZY + y + z + 12t. | ideas/I006.md, Theorem 1 and Corollary 3 | ZY on each of the three faces supplies F₂ there by SSA. | Exact | `442f76d0f4e8320f…` |
| 20 | [L024](../../lean/finite/L024/Statement.lean) | identity | J = M − x = I(A:C) − d₁ = I(B:C) − d₂. | ideas/I001.md, One exact Markov condition; ideas/I002.md, Proposition 4; ideas/I006.md, Corollary 3 | Transfers J when a Markov sector is read and bounds it by either endpoint mutual information under SSA. | Exact | `3895f688f0aac980…` |
| 21 | [L022](../../lean/finite/L022/Statement.lean) | arithmetic | The purified locking profile gives Ing = 2, J = m−1+1/d, d₁ = d₂ = 1−1/d and N = 14m+10−2/d. | ideas/I003.md, Attack §1, Choose the purification as the fourth party | The refutation of the uniform materialization budget occurs at positive Ing. | Exact formal substitution of the supplied table; its spectral derivation is analytic. | `8fd4498518241801…` |
| 22 | [L023](../../lean/finite/L023/Statement.lean) | certificate | The slack in (7) with L = I(W:CD∣AB) is the sum of six unit-weight CMIs. | ideas/I001.md, The replica inequality (7) and Attack §1a, rows 6–11 | The joint cost for a prefix is ≤ L in the replica argument, giving (7) with the filed budget. | Derived certificate; the source chains the same SSA steps. Substitution of the prefix joint cost identifies their exact slack. | `ba99b54ef6db3e73…` |
| 23 | [L020](../../lean/finite/L020/Statement.lean) | arithmetic | The reweighted six-atom counts at e = 1/8 give the exact odds 3³⁶5²⁰/(2¹⁸11¹¹13¹³) < 1 for 2^(24 Ing), with d₁ = 0. | ideas/I001.md, A negative witness on the single exact Markov face and Attack §2 | The negative example on the exact d₁ face has a strict sign independently of rounded entropies. | Exact | `21fcb98146db95ee…` |
| 24 | [L021](../../lean/finite/L021/Statement.lean) | arithmetic | The fair phase-flag witness has 2^(4 Ing) = 729/1024 < 1 when x = y = z = 0. | ideas/I005.md, Attack §1, Conjecture Q | Integer sign of the block-pure counterexample to conjecture Q, conditional on the stated flag construction. | Exact integer form of the attack’s 3/2 − 2h₂(1/4). | `3e4e101600399abb…` |

### Finite findings with counter-instances

These entries preserve the disputed reading. Only the 24 rows above have packages.

| Finding | Status | Source wording or reading | Integer counter-instance and consequence |
| --- | --- | --- | --- |
| F01 | **suspect** | I002 Route 1 says “the residual after subtracting the nine terms” is the negative sum of the three Markov costs. | If the left side is the *printed* left side, take C and U to share one fair bit, A,B,D constant. The three costs are 1,1,0. The printed residual is 0, whereas the description gives −2. The description is correct for the left side *before adding* the costs. L001 uses the displayed equality after its two common terms cancel. |
| F02 | **suspect** | I002 Route 1, “Every term is a conditional mutual information,” if that includes the signed difference t(U). | Take independent fair bits A,B, C their parity, U,D constant. Then I(A:B∣U)=0 and I(A:B∣UC)=1, giving t(U)=−1. The nine terms on the right are CMIs. |
| F03 | **suspect** | I004 Attack §1j gives 62 as the smallest k for c=5; the Verdict repeats that cutoff. | At k=61, d=2⁶¹, the source's chord bound gives J≥59+2/d and t≤2−2/d. Thus 5d[J−5t−(4k+1)/5]≥60. Even η=1/(1000d) works since N≤862. At 1≤k≤60 the upper bound on the scaled gap is (k−61)2ᵏ+115. Its maximum is −5. L019 records both checks. |
| F04 | **suspect** | I005 Verdict groups “every hidden label” with replica families at cost at least (m−1)nS(C∣AB) on 𝔉. | Take n=1, m=3 and L=K=C on 𝔉. In units of its strictly positive S(C∣AB), κ=1 while the proposed lower bound is 2. Proposition B(a) gives the minimum *label* cost nS(K∣AB). Proposition B(b) concerns the joint *replica* cost. At m=1 the latter is exactly zero. |
| F05 | **suspect** | I005 Attack §4 identifies the broader reading that block purity forces replicas to cost “as much as identical copies.” | For a single fair classical bit C and fixed pure ABD, K is constant. At n=1, m=2 an independent fair replica has T+U=0; an identical copy has T+U=1. In general the distinction is between S(K∣AB) and S(C∣AB). On 𝔉 they agree. |
| F06 | **suspect** | I005 Conjecture Q asserts Ing≥0 on every block-pure input of its classical-C class. | The attack's four equal phase labels give x=y=z=0. Counts for AB are 1,2,1 with total 4. The asserted sign requires 729≥1024. L021 records the opposite strict comparison, conditional on the source's marginal calculation. |
| F07 | **suspect** | I003 Attack §5 reports an unrestricted identity in Ligthart immediately before (3.24), with residual zero as printed. | Using the attack's residual I(C:E∣AB), let C=E be a fair bit and A,B,D be constant. The residual is 1. Add I(C:E∣AB) on the right or impose its vanishing. This concerns the quoted prior display; E2 itself balances. |
| F08 | **suspect** | I006 Proposition 5 and Attack §5 report that the version of (46) in Majenz (2.15) omits S(D). | For the pure four-party GHZ vector assign 1 to every proper nonempty group, 0 to the full group. Both antecedents hold. The attack reports original slack 0, hence dropping S(D)=1 gives −1. The external displays are identified through the local attack; no external source was fetched. |
| F09 | **suspect** | I005 H3 asserts 𝒞_H(K) is a proper subset of the classical-C class 𝒞. | The attack's fixed AB and Bell pair CD have κ=t=0 with a constant label, but S(C∣D)=0−1=−1. Classical C would require S(C∣D)≥0. The attack's corrected inclusion is 𝒞_H(K)∩𝒞 ⊊ 𝒞. The membership assertion itself uses states. |
| F10 | **suspect** | I004 Attack §5 says k/m “grows faster than” (k−21)/5. | No range for m accompanies this comparison. At fixed m=6 the two linear slopes, multiplied by 30, are 5 and 6. At k=210 the two displayed quantities are 35 and 189/5. A larger first slope requires m<5, including the filed m=2 case. This comparison gives no general obstruction to tensoring for all m. |
| F11 | **suspect** | I005 Verdict deduces E1 from H on every 𝒞_H(K). | In the printed family take w=4, d=16 and the allowed q with h₂(q)=1/2. In sixteenths, the minimum label cost is 33 and t=30, so κ≤2t holds. At n=1,m=2 the minimum unprocessed replica cost 33 exceeds budget 30+16ηN for sufficiently small η. H2's deduction needs κ≤t. This example leaves E1 with different channels undecided. |

**Other readings that matter.** In I006 C3, “every m” for Gₘ starts at 2. At m=1 its denominator m−1 is zero. L014 uses the range in P6. In P7 the inference about penalties needs the equality Ing=x+y+z−M. The bound Ing≥−M alone does not imply it. The pivot-AC R-family also contains I(A:C)=2 on each ray. If “use only five or six of the 18 forms” is meant as a statement about its unrearranged addends, those addends do include a nonvanishing term. The identity I(A:C)=M−x+d₁ shows how to put it into the stated penalty form. None of the class-restricted inequalities establishes exclusion from the full quantum cone.

**Arithmetic review.** Python integer coordinate arithmetic compared the formal SSA sums on all 31 unit-coordinate assignments. Python also evaluated the 512 basic slacks per point, formed the 40 purified elemental rows, used exact rational elimination to obtain the integer row combinations, and grouped the six-atom weights. The other cancellations, denominator clearings and counter-instances were checked by hand. Each rank result has two independent ingredients: its 14 reconstruction equations give rank at least 14; the nonzero annihilated vector and all 40 slacks in L003 or L004 give rank at most 14 and identify the exact active set. The nonzero values of M on the rays fix the allowed sign in the basic cone. Lean acceptance remains for the referee.

## Frozen statements

The SHA-256 of each `Statement.lean` at registration. A change to a statement is a new hash and
a dated amendment in `experiments.md`.

| Claim | SHA-256 of `Statement.lean` |
| --- | --- |
| `L001` | `09c9a6d24511e170bf85d08d61fa628e635cb8b58009eb26431194d980935fd5` |
| `L002` | `dde5c742d8e7f0f0cde220ec27745e5bb5748492b71c8d51e397efc547612b99` |
| `L003` | `8670ba5459f71239f462aad2623eb4793e14edb5aedd764a69d03a02109018ee` |
| `L004` | `d91314aeddd5925e0dc39a1b62bd4ab39f6045ce6691b0b594ed2816c37853fb` |
| `L005` | `0dd5634939532b70596e12606786f0f686d2c4ad779ec67345bcf16a61898f31` |
| `L006` | `7cb52f63edba2818f8dcb6a98ac59e3d8270f4df68fa070533ccd6ae5a1b03c2` |
| `L007` | `a33027438742d231206d757ec9630df32b10a2a8714cfb5b6859f35b64c18452` |
| `L008` | `6bce5a45f1aa77f71fce830c87f251db53c3d1721ff139dbe8b785031d20a0a7` |
| `L009` | `dc4dc5843d503c213148198a14aa1a00d44c07b4133e18ffdbcf59fcbf4c7b67` |
| `L010` | `9cedeecda8761512b8de38ad4c5d2346ec8d34d991c6117f0fdbf21256ca7130` |
| `L011` | `0d25754e8ba84585bbe2bb0b55ee18775826427a9befbdc7a77d5117a7b4e2b8` |
| `L012` | `4c21ac12bb6de3e1027f132f9fa9b7f1fc66a8cea3be15f81b82c0c483b47015` |
| `L013` | `5542d4b8f1327b4371e0d20a5401de2a1a9516fe737344d578a8a1f6508d6a4e` |
| `L014` | `3dae6ff694579a8bac53e4ad4f19ba6d5504736c6f8d82134b6fc2269d4e9591` |
| `L015` | `442f76d0f4e8320f509742901dea8a8fa3eb7c0b9f749fd07995fd3081997edd` |
| `L016` | `07fbc344116054abe218f21b5f99a8b9cb6f48ca08c40e6fad3c76e32f67b3e2` |
| `L017` | `cd7b58bfdf7e47f77ebcb06ac4672776652cfdde0af3b6bab79a3f2e2b2c5b91` |
| `L018` | `8aee9edec3a10cc197faa4e2ce1d2787500012a13b374b227d04e99b57835cee` |
| `L019` | `5c47739d2289cf0166355c63123e2bd9a98a483aae93ca80b5a1735e15cbe852` |
| `L020` | `21fcb98146db95ee3353709550ffde3d55154fd89152aa8493bd7044e4629458` |
| `L021` | `3e4e101600399abb1c36e1183f724c73d447f240e08fd883d28234c3bf019ed8` |
| `L022` | `8fd449851824180157aa0ae0ac843c4c4d21c59efaf5044e11df7738b83e112a` |
| `L023` | `ba99b54ef6db3e73418d668b9e904f67b76de66d174e1b60592a27691558b887` |
| `L024` | `3895f688f0aac9805e12aacd919d89ad847c7f69970f8b589b11f242d857001f` |

## Replacements, 2026-12-03

The fidelity reading (`lab-5-reading.md`) found that seven statements do not state their rows.
By the lab's rule a statement is never edited: each of the seven keeps its id and its hash, and
a replacement is a new claim for the same registered row. The writer of the first 24 packages
wrote the replacements, without running Lean; its note follows, unedited apart from the links.
The reading then affirmed all seven.

| New claim | Registered row | Change to the sealed proposition | What to check in the next reading |
| --- | --- | --- | --- |
| [L025](../../lean/finite/L025/Statement.lean) | L003 | Removed the separate profile entry I(A:C) = 2 and the equality to the list of 40 elemental slacks for R7. | The basic inequalities and the 12 listed values include N = 46 and 2F₂ = −2. I(A:C) still enters the formula for R₂. |
| [L026](../../lean/finite/L026/Statement.lean) | L004 | Removed the separate profile entry I(A:C) = 2 and the equality to the list of 40 elemental slacks for R8. | The basic inequalities and the 12 listed values include N = 60 and 2F₂ = −2. I(A:C) still enters the formula for R₂. |
| [L027](../../lean/finite/L027/Statement.lean) | L011 | Added that the printed R7 has a nonzero ABCD coordinate and satisfies all 18 active equations. The proportionality implication uses the same equations. | Read the 15 witness coordinates in mask order. Its last coordinate is 2. This witness and the 14 proportionality equations give a one-dimensional kernel. |
| [L028](../../lean/finite/L028/Statement.lean) | L012 | Added that the printed R8 has a nonzero ABCD coordinate and satisfies all 15 active equations. The proportionality implication uses the same equations. | Read the 15 witness coordinates in mask order. Its last coordinate is 2. This witness and the 14 proportionality equations give a one-dimensional kernel. |
| [L029](../../lean/finite/L029/Statement.lean) | L013 | Removed N = 70, I(A:C) = 3, 2F₂ = 11, ZY = −1, ZY₈ = 6 and R₂ = −1 from the witness profile. | The reading says “six” entries remain. The row names seven, all retained in the order M, x, y, z, d₁, d₂, Ing. The basic inequalities still apply. |
| [L030](../../lean/finite/L030/Statement.lean) | L018 | Replaced the exact scaled margin of 442 and its positivity with a direct strict comparison between the scaled ceiling and 20642. | Both sides use units of 1/1000 per copy. The first conjunct still computes the budget bound from 23, 2 and 358. |
| [L031](../../lean/finite/L031/Statement.lean) | L019 | Removed the equality fixing the scaled lower gap at 60. | The lower gap is strictly positive at k = 61. The upper gap is strictly negative at every k from 1 through 60. The bounds on J and t come from I004. |

The changes were reviewed by hand against the registered rows. Python copied and edited source text. No Lean invocation, compilation or tests were run. Independent fidelity readings and referee verdicts are pending.

| New claim | States the row of | SHA-256 of `Statement.lean` |
| --- | --- | --- |
| `L025` | `L003` | `3e55b41158c05e1a27d79e49881e1c0b9c8b2ce37555acb454b562fedfd27f9b` |
| `L026` | `L004` | `26d8e80bab524471d8e8a25a4ca79ece7f0c6d1bed470d5ae67f6ac5878567ea` |
| `L027` | `L011` | `21a61eb33f60353566fa3f609c2b6d04655eb45cd0ac15e14d54a509edaec299` |
| `L028` | `L012` | `c335984f4af16157c71ec99a0abd59200bd93aa4daaacc24c2cc5036b0837fca` |
| `L029` | `L013` | `39bda5696d18175a18124be90b43400d685c933f6d378d2d76089d4a184af6ba` |
| `L030` | `L018` | `25ea5f86e2de58bb6eadebff7cbdadc6b2bdb4d18ae6f6521bbae168410b3946` |
| `L031` | `L019` | `316ffc2b812e027e69d651e8f1ffd25d5427bd0f545517557c77d413f8984c08` |

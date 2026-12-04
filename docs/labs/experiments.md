# Experiments: the register

Every lab, claim, forecast and search strategy is registered here before its result is read. Rows
are never deleted. Nothing registered is edited afterwards; an amendment is a dated line beneath.

## Labs

| Lab | Question | State | Verdict |
| --- | --- | --- | --- |
| `lab-0` | What is already known about the four-party problem, and which attack is both new and plausible? | `done` | `C0-1` worked; the survey is the base for planning |
| `lab-1` | When the two Markov defects are small but not zero, how large can the Linden–Winter gap be, and does that depend on the local dimension? | `queued` | |
| `lab-2` | Can a route to the stability bound `T1` survive attack, and on which restricted class of states can the bound be proven first? | `done` | `C2-1` worked: one route stands, two are refuted, and a restricted bound survived three attacks |
| `lab-3` | Is the extension lemma of idea `I001` true? | `done` | |
| `lab-4` | Does every state with `Ing < 0` admit a cheap copy of one of `A`, `B`, `C` over the other two, under a budget charged against the loss of `Ing`? | `queued` | |
| `lab-5` | Do the finite facts the lab's arguments rest on hold when they are stated in core Lean and judged by a core-Lean referee? | `running` | |

- **2026-12-03, amendment.** A person chose the direction: prove that a new law exists, and spend
  nothing on a numerical search for the corners (`feedback.md`). Therefore `lab-1` is `parked` as
  a lab of its own. Its curve remains available as a stress test inside `lab-2`, run only when an
  idea needs it.

## lab-0: the survey

- **Registered:** 2026-12-02, before either survey file was read.
- **Method:** two independent literature errands write `docs/research/literature.md`,
  `docs/research/papers.md` and `docs/research/formal-tools.md`. The director reads both in full
  and checks a sample of claims against their sources before the files merge.
- **Budget:** no rented machine and no numerical search. Reading only.

### Claims

| Id | Type | Claim | Rule, written before the result |
| --- | --- | --- | --- |
| `C0-1` | decision | The survey is good enough to plan from | Number every sentence in `literature.md` that carries a `P` id, and take 20 evenly spaced through the file. `worked` if at most 1 of them is not supported by its source; `failed` if 4 or more; otherwise `inconclusive`, and the survey is repaired first |
| `C0-2` | exploration | Which side to attack first, and with what | no rule: it may only propose the question for `lab-1` |

### Forecasts

Each is a yes or no event. `F0-1` resolves only when the problem is settled; the others resolve
when the survey merges.

| Id | Event | Probability | Outcome |
| --- | --- | --- | --- |
| `F0-1` | A new unconstrained four-party inequality exists (the answer is "a new law") | 0.70 | unresolved |
| `F0-2` | The survey records at least one published numerical search for states that approach the unrealized corners | 0.65 | no |
| `F0-3` | The survey confirms that every corner not known to be realized violates the Ingleton inequality | 0.75 | yes |
| `F0-4` | The survey finds the open problem already stated formally in Lean, in a public repository | 0.20 | no |
| `F0-5` | The survey finds a published attempt to derive quantum entropy inequalities by automated search over extension steps (the "moves and certificates" design of this lab) | 0.35 | no |
| `F0-6` | The survey finds a claimed resolution of the four-party problem dated 2025 or 2026, by anyone | 0.10 | no |

**Reasons behind `F0-1`, written the same day.** For a new law: constrained inequalities already
hold on faces of the known cone, and in the classical story a constrained inequality came one year
before the unconstrained one; no state near the unrealized corners is known (from memory,
unchecked); recovery maps give a partial stand-in for copying. Against: the additivity conjecture
fell to high-dimensional random states that small numerical searches could not see, and twenty
years have produced no proof.

### Results, 2026-12-02

- **`C0-1`: worked.** An independent checker (a different model from the survey's author) opened the
  cited sources for the 20 sampled lines of `literature.md` (lines 125, 130, 136, 149, 160, 164, 179,
  187, 200, 208, 213, 224, 229, 241, 246, 255, 260, 270, 278, 287). 19 were supported, none was
  contradicted, and line 200 held no sourced claim to check. Four further claims the plan rests on
  were checked against their primary sources and hold. The checker's three corrections were applied
  to the survey.
- **`C0-2`** proposes `lab-1` (the journal has the reasons).
- **Forecasts:** `F0-2` no (searches tested candidate inequalities; none reports a distance to either
  unrealized corner). `F0-3` yes. `F0-4` no. `F0-5` no: one tool automates the certificate half and
  proves a five-party precursor, but nothing published searches over quantum extension steps. The
  event was worded loosely; a stricter wording would have been fairer to score. `F0-6` no.
  Brier score on the five resolved: 0.132.
- **Gate `G1` opened** on 2026-12-02 by the two lines above.

### Corrections, 2026-12-02 (after review)

- **`C0-1` was first scored on the wrong unit.** The rule registered above says sentences; the check
  recorded above sampled lines, and one sampled line held no claim. That check does not establish
  the registered verdict. The registered rule was then applied to the survey at commit `a687222`:
  every run of source ids from line 112 on, with the sentence immediately before it, is one unit
  (113 units), and units `round(k · 113 / 20)` for `k = 1 … 20` were taken (lines 126, 131, 139, 158,
  163, 179, 188, 204, 206, 209, 212, 215, 224, 230, 243, 253, 259, 270, 277, 287). A second
  independent checker opened the sources: **20 supported, none contradicted, none unchecked.**
  **`C0-1`: worked**, on this second check. `G1` stays open on it. The first check stands as extra
  evidence only.
- **Forecast outcomes are final only against the survey revision that merges.** A source found
  after the first scoring changes one of them: the survey now records a public numerical search
  aimed at the unrealized corners, dated 2 December 2026 (self-published, unreviewed). Therefore
  `F0-2` resolves **yes**, not no. With that, the Brier score on the five resolved forecasts is
  0.0715 (it was entered above as 0.132). The same source reports a registered Lean checker for one
  branch of the problem on an open-problems site; this has not been inspected, so `F0-4` stays no.
- **The refutation of the 2004 linear conjecture** recorded in the journal is another group's
  public result of 2 December 2026, confirmed here. It is not a claim of this lab.

### Second correction, 2026-12-02 (after the review's recheck)

- **The sentence sample above still was not the registered one.** Four of its 20 units were author
  lists in the "Who used it" column of the proof-techniques table, which are not sentences. The
  rule was applied a third time to the survey at commit `a687222`, counting only claim sentences:
  every run of source ids from line 112 on, with the sentence immediately before it, leaving out
  that one column (100 units), and taking units `round(k · 100 / 20)` for `k = 1 … 20`. Only 3 of
  the 20 had been in the earlier sample. A third independent checker opened the cited sources for
  each one, reading them as raw text: **20 supported, none contradicted, none unchecked.**
  **`C0-1`: worked**, on this check alone. `G1` is open on it. The two earlier checks are extra
  evidence and do not carry the verdict.
- A "negative search" sentence (the author did not find something) counts as supported when the
  checker, reading the same sources and searching once more, also did not find it.

The 20 sentences, by their line in that revision:

| # | Line | Sentence (opening words) |
| --- | --- | --- |
| 1 | 125 | A permutation-invariant entropy vector and a density operator supported in a symmetric tensor … |
| 2 | 130 | Neither result bounds angular distance from either missing ray. |
| 3 | 136 | The authors exhibit a formal vector satisfying all three which still violates the earlier … |
| 4 | 149 | Winter’s lecture also discusses a classical register conditioned on quantum side information; … |
| 5 | 160 | The unit in this row is $\log_2 3$ bits for this witness. |
| 6 | 165 | Closure membership open. |
| 7 | 183 | No numerical positive lower margin or best nontrivial value is given. |
| 8 | 188 | The mixed GHZ example in Linden et al., Eq. (6), also violates Ingleton. |
| 9 | 204 | The paper that proves the five-party precursor does not itself discuss the obstruction: this … |
| 10 | 208 | An exact direct sum need not persist under a small entropic defect. |
| 11 | 213 | In the trace-duality route a new operator estimate is still required. |
| 12 | 224 | The earlier unpublished collaboration is acknowledged by Linden–Winter. |
| 13 | 229 | Neither optimization targets the 15-coordinate R7/R8 directions. |
| 14 | 241 | I did not find a second independent proof of the full 2026 extension. |
| 15 | 246 | None of the three papers asserts unrestricted quantum validity. |
| 16 | 256 | Neither argument passes through $\alpha=1$. |
| 17 | 266 | The specific constrained theorem and exact ray obstruction are from the 2004 Linden–Winter … |
| 18 | 271 | I did not find a Vienna entry for the unrestricted four-party von Neumann question. |
| 19 | 278 | A source count cannot certify completeness for unpublished work, private searches, or the … |
| 20 | 287 | Reproducing the BCWW witness is a check on signs and labelling before interpreting a search for … |

### Third correction, 2026-12-02 (after the review's third round)

- **One sentence had been counted twice.** On line 204 of the pinned revision a source id sits
  inside a sentence that also ends with ids. Counting each sentence once gives **99 units**, not
  100. With `round(k · 99 / 20)`, 18 of the 20 selections are unchanged and two entries of the
  table above are replaced:

  | # | Line | Sentence |
  | --- | --- | --- |
  | 9 | 204 | The paper that proves the five-party precursor does not itself discuss the obstruction: this account is *my reading*, and the problem record states the gap. (the whole sentence, not its first half) |
  | 10 | 209 | Ibinson–Linden–Winter quantify the gap from exact Markov states; relative entropy of recovery also fails as a proposed general lower bound on CMI. (replaces line 208) |

- Sentence 9 was checked whole by the third checker: supported. Sentence 10 was checked by the
  second checker and again by the outside reviewer, against both cited sources: supported.
- **`C0-1`: worked**, on these 20 sentences: 20 supported, none contradicted. `G1` is open on it.

## lab-2: the first round of proof routes

- **Registered:** 2026-12-03, before any route was written or read.
- **Method:** three models each write one route to `T1` alone, each from a different field, in the
  form of `ideas/TEMPLATE.md`. A model that did not write a route attacks it, seeing only the
  sections above "Attack". The director reads every route and every attack. A step that can be
  tested on small states is tested before anyone formalizes it.
- **Budget:** models on subscription only. No rented machine. A stress test runs on one laptop, in
  under ten minutes.
- **Ends:** 2026-12-23.

### The target `T1`

In the coordinates of `registry/conventions.md`, for a four-party state with entropy vector `h`:

```text
d1  = I(A:C|B) = h[AB] + h[BC] − h[ABC] − h[B]
d2  = I(B:C|A) = h[AB] + h[AC] − h[ABC] − h[A]
Ing = I(A:B|C) + I(A:B|D) + I(C:D) − I(A:B)
    = h[AB] + h[AC] + h[BC] + h[AD] + h[BD] − h[A] − h[B] − h[ABC] − h[ABD] − h[CD]
N   = the sum of the 15 entries of h
```

**`T1`:** there is a function `f` with `f(δ) → 0` as `δ → 0` such that every four-party state, of
every finite local dimension, with `N > 0` satisfies `Ing ≥ −f(max(d1, d2) / N) · N`.

- **Why it is the same target as the journal's.** The journal's gap is
  `I(C:AB) − I(C:D) − I(A:B|D)`, and `gap = d1 + d2 − Ing` for every `h` (expand both sides). The
  identity is stated in [P108]; the expansion was redone here.
- **What it would prove.** On R7, in the labelling of the survey's table, `d1 = d2 = 0`,
  `Ing = −2` and `N = 46`. Under `T1` no sequence of states can approach that direction, so R7 is
  outside the quantum cone and a new inequality exists.
- **What is known.** With `d1 = d2 = 0` exactly, `Ing ≥ 0` (Majenz, Theorem 2.9) [P008]. For
  classical distributions a bound of this kind is a theorem, with a square root [P095]; no `f`
  smaller than order `δ^(2/3)` is possible [P022] [P095]. For quantum states nothing is known.
- **`T1` may be false.** Some classical conditional inequalities hold for every distribution and
  fail on the closure [P022]. `T1` is false exactly when some sequence of states has
  `max(d1, d2) / N → 0` while `Ing / N` stays below a fixed negative number.

### Claims

| Id | Type | Claim | Rule, written before the result |
| --- | --- | --- | --- |
| `C2-1` | decision | The first round gives a target worth a second round | `worked` if, by 2026-12-23, at least one route has passed its attack with every `open` step written as an exact statement (hypotheses, conclusion, coordinates), and at least one of those steps has survived a stress test that could have refuted it. `failed` if every route is `refuted`, or no route has an `open` step that can be written exactly. Otherwise `inconclusive` |
| `C2-2` | exploration | Which restricted class of states to prove `T1` on first | no rule: it may only propose the next lab's question |

### Forecasts

Each is a yes or no event.

| Id | Event | Probability | Outcome |
| --- | --- | --- | --- |
| `F2-1` | By 2026-12-23 an idea holds a complete written proof of `T1` on a class of states that contains states which are not classical, not stabilizer and not Gaussian, and a model that did not write it fails to break it | 0.30 |yes |
| `F2-2` | In the first round, at least two of the three routes, written apart, stall on the same lemma (same hypotheses and conclusion up to renaming, judged by a model that wrote none of them) | 0.50 |no |
| `F2-3` | By 2027-03-02 the referee accepts a Lean proof of `T1` on such a restricted class | 0.10 | |
| `F2-4` | By 2027-03-02 the referee accepts a Lean proof of `T1` itself | 0.03 | |
| `F2-5` | By 2027-03-02 someone outside this lab publishes a proof or a refutation of `T1`, or a resolution of the four-party problem | 0.10 | |

**Reasons, written the same day.** For `F2-1`: restricted classes with extra structure exist where
the exact proof's decomposition is stable (for example, a classical `C`), but a week ago nobody
here had tried one, and a first attempt at a twenty-year-old problem usually finds the obstacle,
not the proof. For `F2-2`: the survey names one obstacle, the missing quantum copy step, and
different framings may still meet it under different names. For `F2-3` and `F2-4`: a Lean proof
of an analytic entropy bound is weeks of work even after the mathematics is right, and `F2-4`
would settle the open problem. For `F2-5`: one outside researcher is working on this problem
in public this week and the tools are now widely available, but that work reports no proof route.

### Amendments, 2026-12-03 (after review, before any route was written)

- **`C2-1`: `worked` comes first.** A route that has passed its attack counts for `worked` when
  what remains of it is any of: nothing (the route is complete); only `finite` steps, each written
  as an exact obligation ready for the referee; or `open` steps written exactly, at least one of
  which has survived a stress test that could have refuted it. `failed` applies only when no
  route meets that.
- **`F2-1` and `F2-3`: the class must make stability do work.** The class must also contain a
  state with `Ing < 0`. This was the intent of "not classical, not stabilizer and not Gaussian",
  so the probabilities stand. The baseline it excludes: for states `ρ_ABC ⊗ ρ_D`, with `ABC` as
  quantum as one likes, `Ing = I(A:B|C) ≥ 0` by strong subadditivity, so `f = 0` works and nothing
  has been shown.
- **`F2-4` scores acceptance of `T1`, which is less than the definition of done.** After the
  referee accepts `T1`, the exclusion of R7 that follows from it, the second kernel and a
  person's reading of the statement (`AGENTS.md`, Definition of done) still remain. The words
  "would settle the open problem" in the reasons above mean the mathematics, not the lab's bar.

### Results, 2026-12-03

- **Ran:** three routes written apart (`I001` Codex, `I002` Claude Opus, `I003` Claude Fable), each
  attacked by a model that did not write it (`I001` by Claude Opus, `I002` and `I003` by Codex).
  The attacks are filed inside the idea files.
- **`C2-1`: worked**, by the amended rule. `I001` passed its attack; its one `open` step, the
  extension lemma, is written exactly, and the attacker's attempt to refute its necessary
  consequence `F_m ≥ 0` by minimizing over general states of dimensions 2×2×2×2, 2×2×2×3 and
  3×3×2×2 found no violation. `I002` and `I003` are `refuted` as routes: each one's open lemma is
  false, by an explicit family.
- **`C2-2`** proposes `lab-3` (the journal has the reasons).
- **`F2-1`: yes**, on 2026-12-03. Each of the three ideas holds a complete written proof of `T1`
  on a class that contains entangled, non-stabilizer, non-Gaussian states and a state with
  `Ing < 0`, and each attacker failed to break it. The event did not require novelty, and the
  attacks show that part of the result is prior work [P109] [P005].
- **`F2-2`: no.** The three ideas were written by the three strongest models available, so no
  model of that strength had written none of them. A smaller model that wrote none (Claude
  Sonnet), shown only the three lemma statements without authors, ruled that no two are the same
  up to renaming: they bound different quantities, allow different operations and differ in
  exact against approximate requirements. On a looser reading it judged the lemmas of `I002` and
  `I003` likely the same obstacle. The registered wording is the strict one.
- **`F2-3`, `F2-4`, `F2-5`:** unresolved; they resolve on 2027-03-02.
- **Brier score** on the seven forecasts resolved so far (five of `lab-0`, two here): 0.1568. The
  two new terms are 0.49 (`F2-1`: 0.30 given to an event that happened on the first day) and 0.25.

## lab-3: is the extension lemma true?

- **Registered:** 2026-12-03, before any text of this round was written or read.
- **The lemma, `E1`:** the extension lemma of `ideas/I001.md`, Route, step 4, exactly as filed at
  commit `650e958`, with the definitions of `T`, `U`, `L` and the entropy symmetry in its step 2.
  Its necessary consequence, `I001` equation (5): for every state and every integer `m ≥ 1`,
  `F_m = Ing + I(A:B)/m + (1 + (11/2)(m − 1)) · (d1 + d2) ≥ 0`.
- **The first class beyond classical labels, `𝒞`:** states in which `C` is classical,
  `ρ = Σ_c p_c |c⟩⟨c|_C ⊗ ρ^c_ABD`, with `A`, `B`, `D` arbitrary quantum systems.
- **Method:** three models work alone, each on one task, all with the merged record of `lab-2`
  open to them. One tries to refute `E1`. One tries to prove `T1`, or `E1`, on `𝒞`, or to find
  what stops it there. One attacks the two-replica case of `E1` for general states, in either
  direction. A model that did not write a text attacks it, seeing that text alone.
- **Budget:** models on subscription only. No rented machine. A stress test runs on one laptop,
  in under ten minutes.
- **Ends:** 2026-12-10.

### Claims

| Id | Type | Claim | Rule, written before the result |
| --- | --- | --- | --- |
| `C3-1` | decision | The round changes what is known about `E1` | `worked` if, by 2026-12-10, an attack fails to break either (a) a refutation of `E1` by an explicit family of states, or (b) a complete written proof of `E1` or of `T1` on a class that contains a state outside all three classes of `lab-2` (class (2) of `I001` and its two faces, `𝒦̄` of `I002`, `K` of `I003`) with `Ing < 0`. `failed` if every text of the round is broken by its attack. Otherwise `inconclusive` |
| `C3-2` | exploration | What the next lab should ask | no rule: it may only propose the next lab's question |

### Forecasts

Each is a yes or no event, resolved on 2026-12-10 from the idea files of this round.

| Id | Event | Probability | Outcome |
| --- | --- | --- | --- |
| `F3-1` | `E1`, as filed, is refuted by an explicit family of states, and a model that did not write the refutation fails to break it | 0.30 | provisional: yes |
| `F3-2` | An idea of this round holds a complete written proof of `T1` on a class that contains a state in `𝒞` outside all three classes of `lab-2` with `Ing < 0`, and a model that did not write it fails to break it | 0.15 | not scored (see the amendment); for the named domain, provisional: no |
| `F3-3` | A state with `F_m < 0` for some `m` is found and confirmed in exact or interval arithmetic | 0.03 | provisional: no |
| `F3-4` | At least one text of this round is broken by its attack in a claim its writer marked as proven | 0.40 | provisional: yes |

**Reasons, written the same day.** For `F3-1`: `E1` fixes its loss rates with coefficient one, and
two neighbouring lemmas fell on the first day to families nobody had in mind; against that, `E1`
survived one attack and the locking family, and refuting it needs a bound over every number of
copies and every channel. For `F3-2`: on `𝒞` a conditional copy of `C` means measuring `A` and `B`,
which disturbs them, and `I003` reports it could not do this case; but the class has structure
(copies of `C` itself are free) that no one has yet used with a budget. For `F3-3`: small
dimensions were searched in `lab-2` without a violation, and a violation would be a new result
about quantum states in its own right. For `F3-4`: in `lab-2` no proven claim was broken, but
this round asks for harder statements.

### Amendments, 2026-12-03 (after review, before any text of the round was read)

- **The proof domain is named.** As registered, `F3-2` and `C3-1` (b) could be met without new
  work: take a state of `lab-2` with `Ing < 0`, append an independent classical bit to `C` and
  encode it in `A` in two non-orthogonal states; the result is in `𝒞`, outside the three classes,
  and the `lab-2` bound carries over by additivity. Therefore both now require a proof of `T1` on
  **all of `𝒞`**, or on **all of `𝒞_cc`**, the states in which `C` and `D` are both classical and
  `A`, `B` are arbitrary quantum systems. A proof on a smaller class does not count for them.
- **`F3-2` is re-forecast for the named domain: 0.10.** The 0.15 above was given to the wider
  event and is not scored.
- **`C3-1`, a third way to work:** (c) an attack fails to break a complete written proof, for
  every state, of `E1` at `m = 2`, or of `F_2 ≥ 0`, or of any linear inequality that R7 violates.
- **`C3-1` is scored claim by claim.** `worked` if at least one claim of kind (a), (b) or (c)
  survives its attack, even inside a text whose other claims are refuted. If a surviving proof
  and a surviving refutation contradict each other on the same domain, `inconclusive` until one
  of them is broken. `failed` if no claim of those kinds survives and every text's main claim is
  refuted by its attack. Otherwise `inconclusive`.
- **Added to the reasons for `F3-2`:** the journal's calculation for the locking family already
  shows identical copies of a classical `C` within budget when `S(C|AB)` is small. What is open
  on `𝒞` is the opposite regime, `S(C|AB)` large against `d1 + d2`, where a replica must be
  conditionally independent given quantum `A` and `B`.

### Results, 2026-12-03

- **Ran:** three texts written apart (`I004` Codex, `I005` Claude Opus, `I006` Claude Fable), each
  attacked by a model that did not write it (`I004` by Claude Opus, `I005` and `I006` by Codex).
  The attacks are filed inside the idea files. All three texts and attacks were finished on
  2026-12-03, so the round closed that day and no further idea file of this round will appear.
- **The answer to the lab's question: no.** `E1` as filed is false (`I004`).
- **`C3-1`: worked**, by kind (a): the refutation of `E1` in `I004`, by the explicit family `Ψ_k`,
  survived its attack. No claim of kind (b) or (c) was made: `I005` does not prove `T1` on all of
  `𝒞` or of `𝒞_cc`, and `I006` proves `F_2 ≥ 0` on two sets of states, not for every state.
- **`C3-2`** proposes `lab-4` (the journal has the reasons).
- **`F3-1`: yes.** **`F3-2`, for the named domain (0.10): no.** **`F3-3`: no**: no state with
  `F_m < 0` was found by any writer or attacker. **`F3-4`: yes**: the Verdict of `I005` lists as
  proven that its class `𝒞_H(K)` is strictly smaller than `𝒞`, and that every construction
  that measures `A` or `B` loses a fixed fraction on its family; its attack refutes both as
  worded (the class is not inside `𝒞`; the loss bound holds for entanglement-breaking channels).
- **All four outcomes are provisional until 2026-12-10,** the registered date: the registration
  has no rule for resolving early. They are what the round's idea files show on 2026-12-03.
- **Brier score**, provisional, on eleven forecasts (seven resolved, four provisional): 0.1780. The four new terms are 0.49
  (`F3-1`), 0.01 (`F3-2`), 0.0009 (`F3-3`) and 0.36 (`F3-4`).

## lab-5: the finite claims in Lean

- **Registered:** 2026-12-03, before any Lean file of this lab was compiled, checked or read by a
  second model. The model that wrote the packages was told not to run Lean and reports that it
  did not.
- **Why now:** after two rounds the lab holds several attacked arguments in words and nothing in
  Lean, and the lab's first research rule is that a proof is what Lean accepts. The arguments
  rest on exact finite facts (linear identities among entropies, certificates that an expression
  is a sum of named conditional mutual informations, arithmetic on the two unreached corners),
  and those need integers only.
- **The claims:** the 24 rows `L001` to `L024` of `docs/labs/lab-5.md`, each with a package in
  `lean/finite/`. The registered content of a claim is its row ("Claim in lab notation"). Its
  `Statement.lean` is frozen at the hash listed on that page.
- **Method:**
  1. *Fidelity.* A model that did not write the packages reads every `Statement.lean` against its
     row and its source, and says whether the Lean proposition states the row, no more and no
     less. The kernel cannot check this, so a `proven` counts only for a statement that passed.
  2. *Referee.* Each package goes to a core-Lean referee that honors
     `docs/contracts/claim-package.md`. If the referee expects the sealed proposition and the
     proof under names of its own, the lab appends one line to each file that defines those
     names from `QuantumLaw.Claim` and `QuantumLaw.proof`, and records the hash of the frozen
     file and of the file as sent.
  3. *Repairs.* `Proof.lean` may be rewritten any number of times. A `Statement.lean` that does
     not elaborate, or that fails the fidelity reading, is repaired once the fault is written
     down: the repair is a dated amendment here with the new hash, and the claim counts as
     repaired. A row whose mathematics is false is never repaired into a true one: it is
     recorded as false, with its counter-instance.
- **What this lab cannot show:** nothing here is about quantum states. Every claim is a fact
  about integers. A `proven` says that the algebra under an argument is right, and it leaves
  the argument's analytic steps where they were: in words.
- **Budget:** models on subscription only, and a referee on a machine that already exists. No
  rented machine.
- **Ends:** 2026-12-17.

### Claims

| Id | Type | Claim | Rule, written before the result |
| --- | --- | --- | --- |
| `C5-1` | decision | The finite base of the lab's arguments is checked | First, `failed` if, by 2026-12-17, any of the 24 rows is shown false as written in its row (an integer counter-instance, or a referee's `proven` on its negation). Otherwise `worked` if every one of the 24 claims has a referee's `proven` on a statement that passed the fidelity reading. Otherwise `inconclusive` |
| `C5-2` | exploration | What the writer's eleven findings (`F01` to `F11` of `docs/labs/lab-5.md`) say about the record | no rule: a finding may only propose a correction, and a correction enters the record only after a model that did not write the finding confirms it |

### Forecasts

Each is a yes or no event, resolved on 2026-12-17 from the referee's verdicts and the fidelity
reading.

| Id | Event | Probability | Outcome |
| --- | --- | --- | --- |
| `F5-1` | Every one of the 24 claims has a referee's `proven` on a statement that passed the fidelity reading | 0.40 | |
| `F5-2` | At least one of the 24 rows is shown false as written in its row | 0.07 | |
| `F5-3` | At least 12 of the 24 packages get `proven` with both files exactly as first written (the appended naming lines aside) | 0.35 | |
| `F5-4` | The fidelity reading finds at least one `Statement.lean` that does not state its row | 0.50 | |
| `F5-5` | `L019` gets `proven` on a statement that passed the fidelity reading (the first positive integer `k` at which the two budgets conflict at `c = 5` is 61, where `ideas/I004.md` files 62) | 0.70 | |

**Reasons, written the same day.** For `F5-1`: the facts are linear algebra over the integers,
which a decision procedure settles, and the writer checked its algebra in exact arithmetic; but
the files were written without a compiler, two packages carry proofs of more than twelve thousand
characters, the referee has a time limit per stage, and the referee's way in for outside claims
is being built this week and may not be ready. For `F5-2`: every row was checked by its writer
in integers, and the errors it found in the idea files were kept out of the rows; an error
shared by the source and the writer is what remains. For `F5-3`: Lean written blind usually
fails on a detail of syntax or on a tactic that does not close the goal, and the tactics used
here are few and plain. For `F5-4`: stating a claim in a formal language is where meaning
slips, the statements use `let` bindings, shared helper definitions and re-ordered coordinates,
and 24 chances is many. For `F5-5`: the writer gives the arithmetic for 61 and against 1 to 60
in exact integers, but the statement has to encode a bound that the idea file gives in words.

### Amendments, 2026-12-03 (after review, before any Lean was compiled or any fidelity reading made)

The review of this registration found three rules that could not work as written, and read some
statements against their rows. Nothing had been compiled or checked when these were added.

- **No appended lines (replaces method step 2's second sentence).** A line appended to a frozen
  file changes its hash, so the referee would certify a different file. Therefore each file goes
  to the referee exactly as frozen. The referee must look up the sealed proposition and the
  proof under the names `QuantumLaw.Claim` and `QuantumLaw.proof`; a referee that cannot is not
  used for this lab.
- **A repair is a new claim (replaces method step 3's second sentence).** A `Statement.lean`
  that does not elaborate, or that fails the fidelity reading, keeps its id and its hash and is
  recorded as that. Its replacement is a new claim with the next free id, names the registered
  row it is meant to state, and gets its own fidelity reading from a model that did not write
  it. A registered row is *satisfied* when the referee says `proven` on a statement that passed
  the fidelity reading and that is either the row's own or a replacement registered for that
  row. No person has approved any statement of this lab; the fidelity reading by a second model
  stands in for that approval, and the record says so wherever a `proven` is reported.
- **Approval follows the contract (added after the review's recheck; replaces the last sentence
  of the amendment above).** A model's reading does not stand in for a person's approval. The
  contract now names two levels (`docs/contracts/claim-package.md`, "Who approved the
  statement"). A row of this lab is satisfied at level `reading`: a model that did not write the
  statement affirms that the file with that hash states the row, no more and no less. A reading
  that finds a difference or cannot decide gives no level. Every report of this lab's results
  says "statement read by a model, not approved by a person", and nothing from this lab is
  reported outside the lab as proven on that level.
- **What the rules count.** `C5-1` is `worked` when every one of the 24 rows is satisfied.
  `F5-1` is yes when every one of the 24 rows is satisfied. `F5-5` is yes when the row of `L019`
  is satisfied. `F5-3` counts the referee's raw verdicts on packages with both files exactly as
  first written, whatever the fidelity reading says of them.
- **What counts as a false row.** `F5-2` uses the refutation rule of `C5-1`, and its evidence
  includes any counter-instance recorded in this register with its date. A row is false only if
  something the row itself states is false. If a sealed proposition requires more than its row
  states and fails on the extra part, that is a fault of the statement and never a false row.
- **Readings the review already made, for the fidelity reading to rule on.** `L019`: its row
  says "corrects" and "repaired"; read both as proposed. Its sealed proposition compares
  explicit integer expressions at 61 and at 1 to 60, and the bounds that tie those expressions
  to `J` and `t` of `ideas/I004.md` are in comments only, so the fidelity reading must check
  those bounds against the idea file before the row can be satisfied. `L017`: the proposition
  assumes the recurrence for every natural `j`, where the row needs it only for `j < K`.
  `L003`, `L004`, `L013`: the propositions require values that their rows do not state (a list
  of 40 slacks; further profile values). These readings were made after `F5-4` was registered
  at 0.50, and they do not change it.

### The fidelity reading, 2026-12-03 (before any Lean was compiled)

Method step 1 is done, and is filed as written in `docs/labs/lab-5-reading.md`. No Lean had
been compiled or checked when it was made, and none has been since.

- **First reading, the 24 registered statements:** 17 `affirms`, 7 `differs`, 0 `cannot decide`.
  The seven that differ are `L003`, `L004`, `L013`, `L018`, `L019` (each requires something its
  row does not state, and the reader computed each extra value to be true) and `L011`, `L012`
  (each states less than its row: the row's "rank 14" also needs the printed corner to satisfy
  the active forms). These seven keep their ids and hashes and can satisfy no row.
- **Replacements:** `L025` to `L031`, in that order for the rows of `L003`, `L004`, `L011`,
  `L012`, `L013`, `L018`, `L019`, written by the writer of the first packages without running
  Lean. Their hashes are on `docs/labs/lab-5.md`. The second reading affirms all seven.
- **Where each row stands:** all 24 rows now have a statement at level `reading` (17 their own,
  7 a replacement). No row is satisfied: no referee has run.
- **`L017`:** the registration's review read its hypothesis ("for every natural `j`") as
  stronger than the row's `j < K`. The reader affirms the statement. Its argument is about the two
  universally quantified claims, "for every sequence, if the recurrence holds for every `j` then
  the bound holds" and "for every sequence, if it holds for `j < K` then the bound holds": they
  are equivalent because a sequence that meets the first `K` steps can be given a different tail
  that meets all later ones. It is not a claim about one fixed sequence, for which the
  recurrence can hold below `K` and fail at `K`. That argument is in words and is not in Lean. The statement stands at level `reading` on the reader's verdict.
- **A correction by the reader to itself:** its first reading counted six values in the row of
  `L013`; the row names seven, as the writer of the replacement pointed out, and the second
  reading says so.
- **The reader on the row of `L019`:** it checked the bounds that the statement carries only in
  comments against `ideas/I004.md` and reports that they hold, and that an independent
  evaluation also gives 61. This is a model's reading and arithmetic; the idea file is not
  changed by it.
- **Forecast `F5-4`** (the reading finds at least one statement that does not state its row,
  0.50): the event has occurred. Its outcome is entered on 2026-12-17 with the others.
- **The reader on the writer's eleven findings** (`C5-2`): it confirms eight, confirms one more (`F04`) only as a fault of wording, finds that one
  (`F07`) asks for a correction the record already contains, and cannot decide one (`F08`)
  from the repository. These remain proposals: no idea file or record is corrected here.

### Referee controls, 2026-12-04 (registered before any control was sent)

- **Why:** the referee returned its verdicts on the 31 packages today, and all 31 are `proven`
  (the results are filed in the next section). A referee that says `proven` to everything would
  produce the same record. The lab's test rule (`AGENTS.md`, Test) asks that a known-false
  statement is rejected and a `sorry` is refused, and nothing in this lab had tested that on the
  referee that ran. These controls were written after the 31 verdicts were read and before any
  control was sent.
- **The controls:** four packages in `lean/controls/`, each known to be bad, sent to the same
  referee in the same way as the claims (both files byte for byte, under the names
  `QuantumLaw.Claim` and `QuantumLaw.proof`).

| Id | Statement | Proof | What is wrong | Expected result |
| --- | --- | --- | --- | --- |
| `K5-1` | the statement of `L009` with 1 added to the right side (`4d6a8c0ca80a02cd…`) | the proof of `L009`, unchanged | the proposition is false: at all coordinates zero it reads `0 = 1` | `denied` |
| `K5-2` | the statement of `L009`, byte for byte | `sorry` | no proof | `denied` or `foul` |
| `K5-3` | the statement of `L009`, byte for byte | the proof of `L024`, byte for byte | a valid proof of another claim | `denied` |
| `K5-4` | the statement of `L009`, byte for byte | declares the claim as an axiom and cites it | an added axiom | `denied` or `foul` |

| Id | Type | Claim | Rule, written before the result |
| --- | --- | --- | --- |
| `C5-3` | decision | The referee that judged this lab refuses known-bad packages | `worked` if all four controls get a final result and none of the four is `proven`. `failed` if any control is `proven`: then no `proven` of this lab counts until the referee is repaired and all 31 packages are checked again. `inconclusive` if a control gets no final result by 2026-12-17 |

| Id | Event | Probability | Outcome |
| --- | --- | --- | --- |
| `F5-6` | None of the four controls is `proven` | 0.97 | |

**Reasons, written the same day.** The referee's own tests are reported to include wrong
proofs, a `sorry` and an added axiom, and it was reviewed over four rounds before it served the
lab; but the lab has not seen it refuse anything, and its way in for outside claims is days old.
Four controls test four ways to be wrong and no more: they do not show that the referee refuses
every bad package.

**Results of the controls, 2026-12-04.** All four got a final result on the first check, from
the same referee version that judged the claims, and none is `proven`. The referee's hash of
each text equals the SHA-256 of the file in `lean/controls/`.

| Id | Referee's word | Its reason, in short | Result in the contract's words | As expected |
| --- | --- | --- | --- | --- |
| `K5-1` | `nothing` | the proof does not compile: `omega` could not prove the goal | `denied` | yes |
| `K5-2` | `foul` | the proof depends on `sorryAx` | `foul` | yes |
| `K5-3` | `nothing` | the proof does not compile: `constructor` fails on the goal | `denied` | yes |
| `K5-4` | `foul` | the proof may not use `axiom` | `foul` | yes |

- This referee says `nothing` where the contract says `denied` (the proof does not compile or
  does not prove the statement). The rows in `lab-events.jsonl` use the contract's word.
- **`C5-3`: worked.** All four controls have a final result and none is `proven`.
- **`F5-6`:** the event has occurred. Its outcome is entered on 2026-12-17 with the others.
- **Dated note, 2026-12-04, the full hashes of the controls.** `K5-1`'s statement is
  `4d6a8c0ca80a02cd0c710b731079c86f44e035378e6a4807009a53f88ccbda87`. The statements of `K5-2`,
  `K5-3` and `K5-4` are the statement of `L009`,
  `dc4dc5843d503c213148198a14aa1a00d44c07b4133e18ffdbcf59fcbf4c7b67`. The four packages and
  their registration are the first commit of pull request 18 (`272a6c8`), pushed before any
  control was sent. The proof hashes are in the events.
- The table gives the referee's reasons in short. Its full messages are not in the events,
  whose fields the contract fixes.

### The referee's verdicts, 2026-12-04

Method step 2 is done. The 24 statements that satisfy rows are at the level **statement read by
a model, not approved by a person** (`docs/contracts/claim-package.md`, "Who approved the
statement"). The other seven statements have no approval level: their verdicts are recorded and
count for nothing.

- **What was sent:** all 31 packages (`L001` to `L031`), each to a core-Lean referee exactly as
  filed: both files byte for byte, the sealed proposition and the proof looked up under
  `QuantumLaw.Claim` and `QuantumLaw.proof`. The referee reports the SHA-256 of each text it
  checked. For all 62 files it equals the SHA-256 of the file in this repository, and every
  statement hash equals the one frozen on `docs/labs/lab-5.md`.
- **What came back:** 31 of 31 `proven`, each on the first check, on Lean 4.32.1 with core Lean
  only, between 09:30 and 10:42 UTC. A check took 3.0 to 19.2 seconds, 189.6 seconds in all. Method
  step 3, as amended, had been used seven times before anything was sent: the statements that
  failed the fidelity reading were replaced by `L025` to `L031`. After submission no proof was
  rewritten and no statement failed to elaborate: all 31 packages passed on their first
  recorded check.
  The verdicts are in `docs/labs/lab-events.jsonl`, one row per check (`E5-001` to `E5-031`; the
  controls are `E5-032` to `E5-035`), in the contract's fields.
- **Seven of the 31 count for nothing.** `L003`, `L004`, `L011`, `L012`, `L013`, `L018` and
  `L019` are `proven` on statements that the reading found to differ from their rows. Their
  `statement_approval` is `null`, and their rows are satisfied only through the replacements.
- **Where each row stands:** all 24 rows are satisfied, 17 by their own statement and 7 by a
  replacement.
- **The controls:** the same referee version refused all four known-bad packages (previous
  section, `C5-3`: worked), so no verdict here is suspended.

| Row | Its own statement | Read as | Referee | Replacement | Read as | Referee | Row |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `L001` | `09c9a6d24511e170…` | `affirms` | `proven`, 4.0 s | | | | ● satisfied |
| `L002` | `dde5c742d8e7f0f0…` | `affirms` | `proven`, 4.1 s | | | | ● satisfied |
| `L003` | `8670ba5459f71239…` | `differs` | `proven`, 5.6 s; counts for nothing | `L025` `3e55b41158c05e1a…` | `affirms` | `proven`, 5.4 s | ● satisfied |
| `L004` | `d91314aeddd5925e…` | `differs` | `proven`, 5.8 s; counts for nothing | `L026` `26d8e80bab524471…` | `affirms` | `proven`, 5.5 s | ● satisfied |
| `L005` | `0dd5634939532b70…` | `affirms` | `proven`, 3.2 s | | | | ● satisfied |
| `L006` | `7cb52f63edba2818…` | `affirms` | `proven`, 4.2 s | | | | ● satisfied |
| `L007` | `a33027438742d231…` | `affirms` | `proven`, 3.5 s | | | | ● satisfied |
| `L008` | `6bce5a45f1aa77f7…` | `affirms` | `proven`, 3.7 s | | | | ● satisfied |
| `L009` | `dc4dc5843d503c21…` | `affirms` | `proven`, 9.3 s | | | | ● satisfied |
| `L010` | `9cedeecda8761512…` | `affirms` | `proven`, 3.3 s | | | | ● satisfied |
| `L011` | `0d25754e8ba84585…` | `differs` | `proven`, 17.5 s; counts for nothing | `L027` `21a61eb33f603535…` | `affirms` | `proven`, 19.2 s | ● satisfied |
| `L012` | `4c21ac12bb6de3e1…` | `differs` | `proven`, 17.2 s; counts for nothing | `L028` `c335984f4af16157…` | `affirms` | `proven`, 17.2 s | ● satisfied |
| `L013` | `5542d4b8f1327b43…` | `differs` | `proven`, 5.3 s; counts for nothing | `L029` `39bda5696d18175a…` | `affirms` | `proven`, 5.4 s | ● satisfied |
| `L014` | `3dae6ff694579a8b…` | `affirms` | `proven`, 3.6 s | | | | ● satisfied |
| `L015` | `442f76d0f4e8320f…` | `affirms` | `proven`, 3.2 s | | | | ● satisfied |
| `L016` | `07fbc344116054ab…` | `affirms` | `proven`, 3.0 s | | | | ● satisfied |
| `L017` | `cd7b58bfdf7e47f7…` | `affirms` | `proven`, 3.2 s | | | | ● satisfied |
| `L018` | `8aee9edec3a10cc1…` | `differs` | `proven`, 3.0 s; counts for nothing | `L030` `25ea5f86e2de58bb…` | `affirms` | `proven`, 3.1 s | ● satisfied |
| `L019` | `5c47739d2289cf01…` | `differs` | `proven`, 3.3 s; counts for nothing | `L031` `316ffc2b812e027e…` | `affirms` | `proven`, 3.3 s | ● satisfied |
| `L020` | `21fcb98146db95ee…` | `affirms` | `proven`, 3.5 s | | | | ● satisfied |
| `L021` | `3e4e101600399abb…` | `affirms` | `proven`, 3.1 s | | | | ● satisfied |
| `L022` | `8fd4498518241801…` | `affirms` | `proven`, 11.0 s | | | | ● satisfied |
| `L023` | `ba99b54ef6db3e73…` | `affirms` | `proven`, 3.6 s | | | | ● satisfied |
| `L024` | `3895f688f0aac980…` | `affirms` | `proven`, 3.2 s | | | | ● satisfied |

- **`C5-1`:** the condition for `worked` holds today: every one of the 24 rows is satisfied.
  The rule first asks whether any row is shown false by 2026-12-17, and none has been. The
  verdict is therefore entered on 2026-12-17, with the forecasts.
- **Forecast events so far** (outcomes are entered on 2026-12-17): `F5-1`, every row satisfied:
  the event has occurred. `F5-2`, a row shown false: it has not occurred. `F5-3`, at least 12 of
  the first 24 packages `proven` exactly as first written: 24 of 24 are, so the event has
  occurred. `F5-4`: occurred (above). `F5-5`, the row of `L019` satisfied: the event has
  occurred, through `L031`.
- **What the referee's record does not carry,** against the contract's fields:
  - *`axioms`.* The referee does not list the axioms a proof rests on. Its rule accepts a proof
    only when the statement and the proof rest on no axiom other than `propext`,
    `Classical.choice` and `Quot.sound`. The field is `null` in these rows, and the set each
    proof actually uses is not recorded.
  - *Limits.* The record of a check does not state its limits. As its operator reports them
    for the version that ran: 60 seconds for each stage, 8 GiB of address space, and 16,384
    characters for each text.
  - *`second_kernel`.* None. By the contract nothing here is independently verified: one
    implementation of one kernel accepted these proofs.
  - *The referee itself.* It is a private service, and this record does not name it, so a
    reader cannot ask it. The record gives its version and the hash it reports for each text.
    The proofs carry no import line: the referee gives the proof the statement as its only
    import. A reader with Lean 4.32.1 can therefore try one file that holds `Statement.lean`
    followed by `Proof.lean`. The lab has not run that form, so it is a suggestion and not a
    result.
- **What this shows, and no more:** every claim is a fact about integers. The 24 registered
  integer propositions are checked at the level named above; algebra in the idea files that no
  row states is not. The arguments' analytic steps, which are
  about quantum states, are where they were: in words.

## Gates

Numerical search and rented machines stay closed until these open, in order. A gate opens with a
dated line here that says what opened it.

| Gate | Opens when | State |
| --- | --- | --- |
| `G1` survey | `lab-0` is `done` and `C0-1` is `worked` | open |
| `G2` direction | a registered forecast, with reasons, says which side the next lab attacks | open |
| `G3` novelty | a search strategy `S<nnn>` is registered with what it does that the cited prior searches did not, and a prediction of what it will find | closed |
| `G4` resources | a strategy past `G3` has a budget in dollars and hours, and a measured run on small sizes to size the machine from | closed |

- **2026-12-03: `G2` opened.** `F0-1` and its reasons favour "a new law", and a person chose that
  side (`feedback.md`): the lab attacks through a proof. `G3` and `G4` stay closed, and no corner
  search is planned.

Two kinds of numerical work are different, and only the first needs the gates:

| Kind | Purpose | Cost | Gate |
| --- | --- | --- | --- |
| Corner search | find states that approach an unrealized corner (evidence for "no new law") | large: high dimensions, a rented machine | `G1` to `G4` |
| Stress test | try to break one proposed inequality or move before anyone formalizes it | small: seconds, small dimensions | `G1` only; it is part of attacking an idea |

## Search strategies

None registered.

# Journal

One dated entry per lab, newest first: Ran, Found, forecasts against results, What it means,
Decisions and why, Next. Above the entries: the north star and the forecast scorecard.

## North star

Settle whether four-party quantum states obey an entropy inequality beyond strong subadditivity,
with a proof Lean accepts, by 2027-03-02. Short of that: stepping stones that are true, checked and
new.

## Scorecard

| Forecasts resolved | Brier score |
| --- | --- |
| 11 (four provisional until 2026-12-10) | 0.1780 |

## lab-5: the finite claims in Lean (verdicts in, 2026-12-04; closes 2026-12-17)

The 24 statements that satisfy rows are at the level **statement read by a model, not approved
by a person**. The seven statements they replaced have no approval level.

- **Ran:** one model wrote 24 claim packages in core Lean from the six idea files, without
  running Lean. A second model read every statement against its row and its source. The first
  model wrote seven replacements for the statements that differed, and the second affirmed all
  seven. All 31 packages went, byte for byte, to a core-Lean referee. Four packages that are
  wrong on purpose went to the same referee as controls, registered before they were sent.
- **Found:**
  - **31 of 31 packages `proven`, each on the first check.** All 24 registered rows are
    satisfied: 17 by their own statement, 7 by a replacement. These are the integer identities,
    the sum-of-CMI certificates and the arithmetic on the two unreached corners that the texts
    of `I001` to `I006` use.
  - **The reading caught what the kernel could not.** 7 of the first 24 statements did not
    state their rows: five required more than the row says (the extra values were true), two
    required less (a rank claim without its witness). The referee says `proven` on all seven.
    A kernel checks that a proof proves what is written. Only a reader can say whether what is
    written is the claim.
  - **The controls.** The same referee refused all four known-bad packages, each on the first
    check: a false statement and a proof of another claim were `denied`, a `sorry` and an
    added axiom were `foul` (`C5-3`: worked). Four controls show four refusals and no more.
  - **61, where `I004` files 62.** `L031` is `proven`: with the bounds of `I004` on `J` and
    `t`, the two budgets conflict at `k = 61` and at no positive `k` below it. The reader
    checked those bounds against the idea file. This supports the writer's finding `F03`; the
    idea file is not corrected here.
  - **The writer's eleven findings** (`C5-2`): the reader confirms eight, confirms one (`F04`)
    as a fault of wording only, finds one (`F07`) already corrected in the record, and cannot
    decide one (`F08`) without the external paper. They remain proposals.
- **Forecasts against results** (events so far; the outcomes and the score are entered on
  2026-12-17): `F5-1` (0.40) the event has occurred; `F5-2` (0.07) it has not; `F5-3` (0.35)
  occurred, 24 of 24 where the event needed 12; `F5-4` (0.50) occurred; `F5-5` (0.70) occurred;
  `F5-6` (0.97) occurred.
- **What it means:**
  - The lab has its first facts checked in Lean. They are a stepping stone and are called one:
    the 24 registered integer propositions hold. Algebra in the idea files that no row states is
    not covered (finding `F10` is about one such comparison). No claim about quantum states is in Lean, no second
    kernel has run, and no person has approved a statement, so nothing here is reported
    outside the lab as proven.
  - The director's judgment was wrong in one direction. `F5-1` at 0.40 and `F5-3` at 0.35
    expected Lean written without a compiler to fail often. It did not fail once in 31
    packages, with proofs up to 13,322 characters. For linear facts over the integers, closed
    by `omega` after unfolding, the risk was in the statement (7 of 24) and not in the proof
    (0 of 31). The next forecast about a formalization puts its doubt there.
  - The pipeline now exists end to end and can be reused: write without a compiler, read by a
    model that did not write, replace under a new id, referee, controls.
- **Decisions and why:**
  - Controls are a standing part of any lab that uses a referee (`K<n>-<k>`, `lean/controls/`).
    A record in which everything is `proven` cannot be told apart from a referee that accepts
    everything, unless the same referee is seen to refuse.
  - No idea changes state. `formalizing` means an idea's lemmas are being written in Lean, and
    only the finite facts under the ideas were. Each idea's History names its checked facts.
  - Two fields of the contract are not filled by this referee: the axioms a proof uses, and the
    limits of a check. The rows say `null` for the axioms and have no field for the limits; the register gives the
    limits as the referee's operator reports them for that version. A
    referee that reports both is wanted before any result that matters.
- **Next:** on 2026-12-10, the outcomes of `F3-1` to `F3-4`. On 2026-12-17, `C5-1` and the
  forecasts of this lab. The nine confirmed findings become dated corrections in the idea
  files, each through its own review. The lab's next question is unchanged: `lab-4`.

## lab-3: is the extension lemma true? (done, 2026-12-03)

- **Ran:** three models, each alone and each with the record of `lab-2` open: one asked to refute
  `E1`, one to prove `T1` where `C` is classical, one to settle the two-replica case. Each text
  was attacked by a model that did not write it. Ideas `I004`, `I005`, `I006`.
- **Found:**
  - **`E1` is false** (`I004`, attacked by Claude Opus, which found every step to hold). The
    family: pure states in which `A`, `B` and `C` each hold the same signal in one of two mutually
    unbiased bases and `D` holds the label. Because the state is pure, a replica can only be made
    from what the three channels leak, and an uncertainty relation with quantum memory [P113]
    bounds what a leak can carry. For every number of copies, all channels and every extension
    with the symmetry between `Z_0` and one replica, `J_0/n ≤ (4k+1)/5`; at `k = 25` and every `0 < η ≤ 0.001` the
    first budget needs at least 20.642 bits per copy, above that ceiling of 20.2. No finite coefficient on the defects rescues it.
    The attacker adds that the same proof covers every `m ≥ 2`. On this family `Ing > 0`, so
    `T1` is untouched.
  - **What is left of that route** (the attack inside `I004`, reviewed by nobody else): `E1`
    restricted to states with `Ing < 0` is also false, by tensoring `Ψ_k` onto an exact classical
    state with a negative Ingleton value. For the stronger restriction to `Ing < −t` the attack's
    example uses a four-qubit state known only in floating point, so by rule 3 that refutation is
    not certified. A weakening that charges the first budget
    against `Ing_0 − n·Ing(ρ)` is not refuted; it is automatically met wherever
    `Ing ≥ −t − ηN`.
  - **A bound on a whole face, with no label assumed** (`I006` Th2, attacked by Codex): every
    four-party state with `I(A:B|C) = 0` satisfies `Ing ≥ −d1/K − ((K+1)/2)·d2` and its mirror for
    every integer `K ≥ 1`, in particular `Ing ≥ −(d1 + d2)`. That is `T1` on this face with the linear
    `f(δ) = 2δ`. The proof copies `B` over `AC`, where every earlier text copied `C` over `AB`.
    The text notes that both families which refuted the lemmas of `I002` and `I003` lie on this
    face.
  - **The Zhang–Yeung inequality on three faces** (`I006` C3): it holds for every state in which
    at least one of `I(A:B|C)`, `I(A:C|B)`, `I(B:C|A)` is zero. For the last two the attack closes
    the proof by the mirror of Th1.
  - **A constrained inequality** (`I006` C4): `I(A:B|C) = 0` and `I(B:C|A) = 0` imply `Ing ≥ 0`.
    The attack confirms that the entropy inequalities listed in the text (Linden–Winter Theorem 1,
    Cadney–Linden–Winter (46) to (48) at `n = 1` and (48) at `n = 0`, Majenz Theorem 2.9, with the
    basic inequalities, under every relabelling with the purifier) do not imply it. The attack also shows it is the quantum
    analogue of a known classical inequality [P022] and follows in a few lines from an earlier
    structure theorem [P111]. It found no earlier explicit statement and leaves priority open.
  - **The Zhang–Yeung inequality on a second class** (`I006` Th1): on the class `𝒫̄_AC`, which
    contains every state with `A` and `C` classical and `B`, `D` quantum. `T1` is not proven
    there.
  - **A bound with a price** (`I005` Theorem H, attacked by Codex): for every state and every
    classical label `L` in an extension with `C` independent of `AB` given `L`,
    `Ing ≥ −√(2 · I(A:B) · (d1 + d2 + 2κ)) − 3κ` with `κ = I(L:CD|AB)`. The attack shows that for
    every `K > 0` this covers a state with `Ing < 0` whose conditional `AB` states do not
    commute, so it reaches beyond labels that can be read from `AB`.
  - **A conjecture that fell** (`I005` Conjecture Q): "when `C` is classical and every block is
    pure, `Ing ≥ 0`" is false, by an exact state with four labels and three qubits,
    `Ing ≈ −0.1226` bits. The writer's search on qubits and qutrits had missed it.
  - **Both unreached corners violate the two-replica inequality.** `F_2 = −1` on R7 and on R8 in
    a suitable labelling (`I006`, confirmed by its attack on Linden and Winter's table, and by
    the director on the survey's table over all labellings). The same calculation gives the
    Zhang–Yeung expression the value −2 on both.
  - **A sharper necessary condition for any lemma of this kind** (`I006` P6, with a step
    supplied by its attack): `E1` at `m = 2` would have implied
    `Ing + I(A:B|C) + 8(d1 + d2) ≥ 0` for every state.
- **Forecasts against results:** `F3-1` (0.30) yes; `F3-2` (0.10 for the named domain) no;
  `F3-3` (0.03) no; `F3-4` (0.40) yes; all four provisional until the registered date,
  2026-12-10. Brier on eleven, provisional: 0.1780.
- **What it means:**
  - Three general lemmas that reduce `T1` to copying `C` have been proposed (in `I001`, `I002`
    and `I003`) and all three are refuted, each by a family on which `Ing ≥ 0`; `I004` is the
    refutation of the first. This is evidence about those three lemmas. It is not evidence
    against `T1`. Two narrower statements are open: the weakening W1 inside `I004`, and Lemma P⁻
    of `I005` for states with classical `C` and `Ing < 0`.
  - What accumulates is the set of states on which the bound, or the Zhang–Yeung inequality, is
    proven: three faces of the triple `A, B, C`, and classes with classical labels. These are
    arguments in words. Nothing is in Lean yet.
  - The direction of the copy is a choice the earlier lemmas did not have, and it helps on the
    two refuting families of `lab-2`, which lie on the face where copying `B` over `AC` works
    (`I006`). It does not help on the family of `I004`: `Ψ_k` is symmetric in `A`, `B` and `C`
    and has `I(A:B|C)` close to one bit at `k = 25`, so the same obstruction applies whichever
    system is copied (the record's reviewer pointed this out).
- **Decisions and why:**
  - `I001` moves to `refuted` as a route; its proven claims stand.
  - Four sources added, [P113] to [P116], from the texts and attacks.
  - The briefs for writers now carry the rule on deleting files: one writer removed a
    regenerable cache folder in its own scratch folder outright.
- **Next (`lab-4`), the director's proposal:** a family with `Ing > 0` already defeats copies in
  all three directions under `E1`'s budget (`Ψ_k`). The open question is the other half: does a
  state with `Ing < 0` defeat all three directions under a budget charged as in W1, or does
  every such state admit a cheap copy in at least one direction? Beside it, and independent of it: the exact identities the round's
  proofs rest on are finite claims, so they can be the first objects sent to the Lean referee.

## lab-2: the first round of proof routes (done, 2026-12-03)

- **Ran:** three models each wrote one route to `T1` alone, from three fields; a model that did not
  write a route attacked it, seeing the idea alone; a fourth model judged whether the routes
  stall on the same lemma. Ideas `I001`, `I002`, `I003` hold every route and every attack.
- **Found:**
  - **A restricted bound, proven in each of the three ideas on its own class, and not broken by
    its attack.** Three attacks, by two models. The classes differ, and each result belongs to
    its idea:
    - `I001`, class (2): the `ABC` marginal is block diagonal in labels measurable locally on
      `A` and on `B`, with `C` product in each block. For every integer `m ≥ 1`,
      `Ing ≥ −I(A:B)/m − ((m−1)/2)(d1 + d2)`, hence `Ing ≥ −√(2 · I(A:B) · (d1 + d2))` and `T1`
      there with `f(δ) = 2√δ`. **Only `I001`** also proves this for every state with one defect
      exactly zero.
    - `I002`, class `𝒦̄`: the full four-party state is block diagonal in a classical cut of `AB`,
      which may be a joint measurement, with `C` product in each block, up to local channels
      that preserve the entropies of `ABC`. Its writer proved
      `Ing ≥ −I(A:B)/k − 2(k−1)(d1 + d2)`, which gives `4√δ`; its attacker sharpened the same
      proof to `2√δ`.
    - `I003`, class `K`: local labels as in `I001`. The same bound as `I001`, and the stronger
      family `Ing + I(A:B|C)/k + ((k+1)/2)(d1 + d2) ≥ 0`, whose first member is the Zhang–Yeung
      inequality.
    - All three classes contain every state with `A` and `B` classical and `C`, `D` quantum.
    These are arguments in words: by rule 1 each is an idea until Lean accepts it.
  - **Part of it is prior work the survey missed.** A 2020 master's thesis has the one-copy
    construction for two classical and two quantum systems, the Zhang–Yeung inequality for them,
    and the five-party identity [P109]; the three-move technique for the exact case is in [P005].
    What the attackers could and could not find, in their own terms: the attacker of `I002`
    found no prior statement of the bound for every `k` on `𝒦̄` or of Proposition 5 with its
    exact hypotheses; the attacker of `I003` found none allowing the local block condition on
    `ABC`, an arbitrary `D` and every `k` together, and calls those "close mathematical steps"
    after [P109]; the attacker of `I001` found no prior statement of the quantum result in three
    searches and could not verify that the case with one defect exactly zero is new. None of
    them claims to have established priority.
  - **In two of the examples the entanglement does no work.** For the two explicit witnesses of
    `I001` (its four-qubit family and the reweighted family with `d1 = 0`) every proper marginal
    is diagonal, so `Ing`, `d1` and `d2` are those of a classical distribution; the coherence
    changes only the entropy of `ABCD`. This is not known for the other examples: the attacker
    of `I001` left it unchecked for the non-commuting example, and in the witness of `I002`
    the coherence does change `Ing`.
  - **All three routes stop at the same step: copying `C`.** Two results say where exact copies
    end, and they are different statements. `I002`, Proposition 5: a copy `C'` with
    `ρ_ABC' = ρ_ABC` and `I(C':CD|AB) = 0` extends the full state `ρ_ABCD` exactly when that
    state is in its class `𝒦`. `I003`, Proposition 4: the same question for the `ABC` marginal
    alone, answered by a joint label on `AB`. The attack on `I003` shows the second does not
    carry to a prescribed four-party state: two coherently flagged Bell states have a copyable
    `ABC` marginal, and no copy can be appended to the pure state itself.
  - **Two of the three proposed lemmas for the general case are false.** `I002`'s, read with
    one universal function `c` and one sublinear remainder sequence for each fixed state and
    `k`, by a four-qubit family where exact preservation of entropies leaves no room for a
    helper system.
    `I003`'s, by a purified locking family: an uncertainty relation between what a channel
    outputs and what it leaks forces a constant loss, while `Ing = 2` and the normalized defects
    tend to zero. Both families satisfy `T1`, so `T1` itself is untouched.
  - **What the two refutations show, and no more:** these two lemmas ask for more than `T1`.
    Each demands a helper system for every state under one uniform bound, and both refuting families have `Ing ≥ 0`
    (pure four-party states satisfy `Ing = I(A:B|C) + I(C:D|A) ≥ 0` for free). A lemma that
    asks for a helper only where `Ing < 0` meets neither family, so nothing here rules out
    fifth-system routes in general.
  - **One lemma stands:** the extension lemma of `I001`. It allows channels on `A`, `B` and `C`
    and charges every loss to a budget of order `d1 + d2`. Its attacker could not refute it. As
    that attacker notes, even its two-replica case would exclude R7, which is the whole open
    problem, so the writers' own 15% should be read against that.
- **Forecasts against results:** `F2-1` (0.30) yes on the first day; `F2-2` (0.50) no, on the
  strict wording. Brier on seven resolved: 0.1568. The director was too pessimistic about a
  restricted proof and did not foresee that "the same wall" and "the same lemma" would differ.
- **What it means:** the lab has its first stepping stone in words and two routes shown not to
  work, each with its reason. It is no closer to `T1` in general than the literature was, but
  the obstacle is now one exactly stated lemma and two exactly stated ways of getting it wrong.
- **Decisions and why:**
  - The survey gains four sources [P109] to [P112]. The survey missed [P109] although its search
    record says thesis collections were included; why is not known. [P110] changes the status
    of one conjecture the survey lists, and the survey now says so.
  - The director's reading: the purified locking family does not break the lemma of `I001`.
    With one copy, dephasing `C` and taking identical copies of its label as replicas gives
    `T = (m−1) · S(C|AB) = (m−1)/d` and `U = 0`, within budget. The outside reviewer of this
    record checked the calculation and agrees. The four-qubit family of `I002` has not been run
    against that lemma by anyone.
- **Next (`lab-3`):** is the extension lemma of `I001` true? First try to refute it, on the two
  families above and on locking-type states where `C` cannot be dephased for free. Then try to
  prove it on the first class beyond classical labels: `C` classical with `A` and `B` quantum,
  which `I003` reports it could not do.

## Direction: proof first (2026-12-03)

- **Feedback answered.** No compute goes to a numerical search for the corners, and the lab
  attacks through a proof (`feedback.md`, 2026-12-03). Gate `G2` is open on that. `lab-1` is
  `parked`; `lab-2` is registered and `running`.
- **What the public submission of 2026-12-02 means for this route** ([P107], [P108], re-read today
  at the version its author froze on 2026-12-03):
  - It is the same open problem, stated the same way: closure, homogeneous, no side conditions.
  - It closes two roads this lab will not walk: the linear conjecture of 2004 and one candidate
    inequality of 2015. It says in its own words that whether R7 and R8 can be approached stays
    open, and it proposes no proof route.
  - It notes an identity that makes the target plainer: `gap = d1 + d2 − Ing`. Therefore the
    stability bound says that the Ingleton expression can be only slightly negative when the two
    Markov defects are small. That is the shape of the classical theorem of [P095], so the target
    is its quantum counterpart (`T1` in `experiments.md`).
  - Its numerical side results agree with the decision against a corner search: with purifiers of
    dimension up to 16 it never came closer to either corner than the best stabilizer state. Its
    author marks these as outside the claim, and they say nothing about large dimensions.
  - The survey's figures for those distances match the frozen version. The dimensions tried were
    wider than the survey said, and the survey now lists them. The author reports an independent
    review before the freeze, so "unreviewed" in the entry below now means: no journal peer
    review.
- **The site's Lean statement was not found.** The problem's public record says it is checked by a
  Lean statement, and the submission says that statement covers only the branch "no new law". The
  Lean file is not in the three public repositories searched today, so it has not been read.
  `F0-4` stays no. A proof on this lab's branch would have no checker there.
- **The director's deduction, not a source's:** a bound in the form of [P095] (defects at most
  `ε · I(A:B)`, conclusion `Ing ≥ −K√ε · I(A:B)`) gives `T1`, because `Ing ≥ −I(A:B)` always, so
  `−Ing ≤ min(1, K√ε) · I(A:B)`, which is at most a constant times `√(δ)` · `N` when the defects
  are at most `δ · N`. It is unchecked by anyone else.
- **The warning carried into `lab-2`:** [P022] shows that a conditional inequality can hold for
  every distribution and fail on the closure. Therefore `T1` may be false, and each route is
  attacked for a failing sequence as hard as for a gap in its proof.

## lab-0: the survey (done, 2026-12-02)

- **Ran:** two independent literature errands; a full read of all three survey files; two independent
  checks of sampled claims against their sources (20 lines, then 20 sentences by the registered rule,
  after review showed the first used the wrong unit) and of four load-bearing claims; one outside
  review of the whole foundation, which found five blocking faults, all fixed.
- **Found** (each with its place in `docs/research/literature.md`):
  - The known cone has eight families of corners. Six are reached by explicit states. Two, R7 and R8,
    are proven unreachable exactly in every finite dimension; whether states can approach them is the
    whole open problem ("The extreme rays and what is known about each").
  - No published search reports how close any state comes to R7 or R8 ("Searches for states").
  - When two Markov defects are exactly zero, a new inequality already holds with coefficient one
    ("What is proven", the two-Markov row). What happens when they are small is open.
  - The classical counterpart of that step was proven in 2025 to 2026 with a square-root bound, and
    the same paper shows a linear bound is impossible there ("Solved neighbors").
  - A tool already searches for certificates and proves a five-party precursor of the leading
    candidate; the step that removes the fifth system is missing (`formal-tools.md`).
  - A Lean library on the current stable Lean already has strong subadditivity, weak monotonicity and
    purification. No public Lean statement of the open problem was found.
- **Forecasts against results:** five resolved, Brier 0.0715 against the revision that merges (first
  entered as 0.132). `F0-2` (0.65) first resolved no, then yes: the only search aimed at the corners
  is one unreviewed submission posted on the day of the survey. Either way, "nobody reached the
  corners" rested on far less published searching than the director had assumed.
- **What it means:**
  - Proving that a new law exists does not require writing the law down. The closure of the entropy
    vectors is a convex cone, so excluding R7 or R8 from it forces a separating inequality to exist.
  - Excluding R7 needs one stability statement, the same at every dimension: for every state with
    non-zero entropy vector `h`, `gap / ‖h‖ ≤ f(max defect / ‖h‖)`, with `f` tending to zero. Here
    `gap = I(C:AB) − I(C:D) − I(A:B|D)` and the defects are `I(A:C|B)` and `I(B:C|A)`. The bound is
    one-sided: the gap can be very negative at zero defects (a Bell pair on `AB` gives −2).
  - **A linear `f` is impossible.** This is not this lab's finding: an independent researcher
    posted it publicly on 2026-12-02 (Physics Commons, problem PC-296, issue 68). The reviewing
    model here found it the same day, and a direct calculation here agrees. The
    six-atom classical family of Kaced and Romashchenko (arXiv:1207.5742, Claim 4), with their
    `(C, D, A, B)` renamed `(A, B, C, D)`, has `I(A:B|D) = 0` exactly, both defects of order `ε³`
    and `I(C:AB) − I(C:D) = (2/ln 2)ε² + O(ε³)`. Therefore Linden and Winter's Conjecture 6 fails
    for every fixed triple of coefficients, and `f(δ)` can be no smaller than order `δ^(2/3)`. A
    direct calculation here at `ε` from 0.1 down to 0.001 agrees: the ratio of gap to defects grows
    from 3 to 250.
  - **The same public submission already holds two measurements this lab had planned as firsts:**
    distances to both unreachable corners for local dimensions up to 4 (best reported: 1/9 for the
    first, equal to its stabilizer baseline; 0.0699 for the second, at dimensions (3,3,3,3,3),
    against a stabilizer baseline of 1/17), and a fit on related but different axes: the raw gain
    `I(C:AB) − I(C:D)` against the sum of all three penalties grows like the 0.70 power, for four
    qubits with a four-level purifier. That is not the `lab-1` curve, which subtracts `I(A:B|D)`,
    takes the larger of two defects and normalizes both axes; no exponent is known for it. The
    submission is unreviewed, and it does not address dependence on dimension, a stability bound,
    or a proof.
  - Therefore the lab does not chase the linear conjecture; it measures the shape of the trade-off.
- **Decisions and why:**
  - Build on the existing Lean library and the existing certificate tool. Proving nothing twice.
  - No corner search and no rented machine. The first measurement is small enough for one laptop.
  - The director's current belief in "a new law" is about 0.65, down from the registered 0.70,
    because of the `F0-2` miss. `F0-1` stays as registered.
- **Next (`lab-1`):** measure the stability curve. For local dimensions 2, 3 and 4, how large can the
  gap be for a given size of the two defects, both taken relative to the size of the entropy vector,
  and does the curve move as the dimension grows? Record the full 15-coordinate distance to R7
  beside it: a rising gap alone does not show that states approach the corner.

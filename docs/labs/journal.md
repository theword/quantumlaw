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
| 7 | 0.1568 |

## lab-2: the first round of proof routes (done, 2026-12-03)

- **Ran:** three models each wrote one route to `T1` alone, from three fields; a model that did not
  write a route attacked it, seeing the idea alone; a fourth model judged whether the routes
  stall on the same lemma. Ideas `I001`, `I002`, `I003` hold every route and every attack.
- **Found:**
  - **A restricted bound, proven three times and attacked three times without a break.** When
    `C` is correlated with `AB` only through classical labels (which covers `A` and `B` classical
    with `C` and `D` fully quantum, and every state with both defects zero), then for every
    integer `m ≥ 1`, `Ing ≥ −I(A:B)/m − ((m−1)/2)(d1 + d2)`, hence
    `Ing ≥ −√(2 · I(A:B) · (d1 + d2))`, hence `T1` on that class with `f(δ) = 2√δ`. `I001` extends
    this to every state with one defect exactly zero; `I003` adds the stronger family with
    `I(A:B|C)/k`, whose first member is the Zhang–Yeung inequality. This is an argument in words:
    by rule 1 it is an idea until Lean accepts it.
  - **Part of it is prior work the survey missed.** A 2020 master's thesis has the one-copy
    construction for two classical and two quantum systems, the Zhang–Yeung inequality for them,
    and the five-party identity [P109]; the three-move technique for the exact case is in [P005].
    The attackers found no prior statement of the bound for every `m`, of the case with one
    defect exactly zero, or of the proof that exact copies exist only on this class.
  - **The quantum content is thin.** In the explicit examples the negative Ingleton values are
    those of classical distributions; the entanglement is real and does no work there. What the
    proofs add is that the classical copy argument still runs with `C` and `D` quantum.
  - **All three routes stop at the same step: copying `C`.** `I002` and `I003` each prove that an
    exact conditional copy of `C` over `AB` exists only on the class above.
  - **Two of the three proposed lemmas for the general case are false.** `I002`'s, by a
    four-qubit family where exact preservation of entropies leaves no room for a helper system.
    `I003`'s, by a purified locking family: an uncertainty relation between what a channel
    outputs and what it leaks forces a constant loss, while `Ing = 2` and the normalized defects
    tend to zero. Both families satisfy `T1`, so `T1` itself is untouched.
  - **The lesson:** a fifth system with small defect is strictly more than `T1` asks. Pure
    four-party states satisfy `Ing = I(A:B|C) + I(C:D|A) ≥ 0` for free and still defeat such a
    system. A route must either process `C` as well, or avoid a fifth system.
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
  - The survey gains four sources [P109] to [P112]. The miss is the director's: the survey's
    search did not cover theses.
  - The director's reading, unchecked by anyone else: the two refuting families do not break the
    lemma of `I001`. On the purified locking family, dephasing `C` and taking identical copies of
    its label as replicas gives `T = (m−1) · S(C|AB) = (m−1)/d` and `U = 0`, within budget.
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

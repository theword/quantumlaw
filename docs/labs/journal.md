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
| 5 | 0.0715 |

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

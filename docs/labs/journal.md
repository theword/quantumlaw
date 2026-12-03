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
| 5 | 0.132 |

## lab-0: the survey (done, 2026-12-02)

- **Ran:** two independent literature errands; a full read of all three survey files; an independent
  check of 20 sampled claims and four load-bearing ones against their sources.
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
- **Forecasts against results:** five resolved, Brier 0.132. The miss was `F0-2` (0.65, outcome no):
  the director believed corner searches had been published and had come up empty. They had not been
  published at all, so "nobody reached the corners" was weaker evidence than it was taken for.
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
    distances to both unreachable corners for local dimensions up to 4 (never below the best
    stabilizer value, 1/9, for the first; never below 1/14 for the second), and a first stability
    exponent, gap ≈ defect^0.70, for four qubits with a four-level purifier. It is unreviewed, and
    it does not address how either changes with dimension, a stability bound, or a proof.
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

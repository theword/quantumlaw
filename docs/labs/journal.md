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
  - Excluding a corner needs only a stability statement: when the defects are small relative to the
    size of the entropy vector, the Linden–Winter gap is small relative to it. Any bound that goes to
    zero with the defects is enough; it does not have to be linear.
  - The classical result says a linear bound can be the wrong target. Therefore the lab does not
    chase the linear conjecture; it measures the shape of the trade-off first.
- **Decisions and why:**
  - Build on the existing Lean library and the existing certificate tool. Proving nothing twice.
  - No corner search and no rented machine. The first measurement is small enough for one laptop.
  - The director's current belief in "a new law" is about 0.65, down from the registered 0.70,
    because of the `F0-2` miss. `F0-1` stays as registered.
- **Next (`lab-1`):** measure the stability curve. For local dimensions 2, 3 and 4, how large can the
  Linden–Winter gap be for a given size of the two Markov defects, both taken relative to the size of
  the entropy vector, and does the curve move as the dimension grows?

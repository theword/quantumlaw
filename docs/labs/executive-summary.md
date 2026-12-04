# Executive summary

As of 2026-12-04, after `lab-3` and with the verdicts of `lab-5` in (it closes on 2026-12-17).
Rewritten at the end of every lab. Read this first.

## Where we stand

| | |
| --- | --- |
| The question | Do four-party quantum states obey an entropy inequality beyond strong subadditivity? |
| Answer so far | Unknown |
| The question, sharpened | The known cone has eight families of corners. Six are reached. Two (R7, R8) are proven unreachable exactly. Can states approach them? |
| Direction | Chosen by a person on 2026-12-03: prove that a new law exists. No search for corners |
| In Lean | 24 finite facts under the arguments below (identities, certificates and arithmetic on integers), each `proven` by a core-Lean referee on a statement read by a model, not approved by a person (`lab-5`). Nothing about quantum states |
| Best results so far, in words | The stability bound `T1` holds, with a linear bound, for every state with `I(A:B\|C) = 0` (`I006`), and with `f(δ) = 2√δ` where `C` is correlated with `AB` only through classical labels (`I001`, `I002`, `I003`, each on its own class) or one defect is exactly zero (`I001`). The Zhang–Yeung inequality holds whenever one of the three conditional mutual informations of `A, B, C` is zero (`I006`). Each survived an attack by a model that did not write it. Part is prior work [P109] [P111] |
| What blocks the general case | The three general lemmas proposed so far that reduce `T1` to copying `C` are refuted (those of `I002`, `I003`, and of `I001` by `I004`), each by states with `Ing ≥ 0`. Two narrower statements are open: W1 (`I004`, Attack) and Lemma P⁻ (`I005`) |
| Lab queued | `lab-4`: does every state with `Ing < 0` admit a cheap copy in some direction? |
| Time left | To 2027-03-02 |

## What is decided

- **Three engines:** numerical work, ideas from several models kept apart, and Lean as the only
  judge (`AGENTS.md`, Architecture).
- **Aim at existence, through stability.** Excluding one unreachable corner from the closure proves
  a new law exists without writing it down. That needs one bound, the same at every dimension:
  the Ingleton expression can be only slightly negative when the two Markov defects are small, all
  relative to the size of the entropy vector (target `T1` in `experiments.md`). It cannot be
  linear in general. If true it excludes both corners: in a suitable labelling each has
  `d1 = d2 = 0` and `Ing = −2`.
- **Proof first.** The numerical engine only stress-tests a proposed step, on a laptop. It does not
  search for corners, and no machine is rented.
- **Three lemmas are closed.** Each asked for copies of `C` for every state under one uniform
  budget, and each fell to an explicit family with `Ing ≥ 0` (journal, `lab-2` and `lab-3`).
  That refutes those lemmas only. One weakening of the last is not refuted (`I004`, Attack).

## The next question

`lab-4`, proposed and not started. Choosing which system to copy handles the two refuting
families of `lab-2`, but the family of `I004` is symmetric in `A`, `B`, `C` and defeats every
direction under `E1`'s budget, with `Ing > 0`. What is open: does a state with `Ing < 0` defeat
all three directions when the budget is charged against the loss of `Ing`?

## What Lean has checked, and what it has not

`lab-5` put the exact finite facts behind the two rounds into core Lean: 24 registered rows, 31
statements (seven were replaced after a second model found they did not state their rows), 31
of 31 `proven` on the first check. The same referee refused the lab's known-bad controls
(`experiments.md`, "Referee controls"). What that buys: those 24 integer propositions are
checked. What it does not buy: algebra in the idea files that no row states is unchecked
(finding `F10` of `lab-5.md` is about one such comparison in `I004`); every analytic step, the ones
about quantum states, is still in words; no second kernel has run; and no person has approved a
statement, so none of this is reported outside the lab as proven.

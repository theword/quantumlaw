# Executive summary

As of 2026-12-03, after `lab-3`. Rewritten at the end of every lab. Read this first.

## Where we stand

| | |
| --- | --- |
| The question | Do four-party quantum states obey an entropy inequality beyond strong subadditivity? |
| Answer so far | Unknown |
| The question, sharpened | The known cone has eight families of corners. Six are reached. Two (R7, R8) are proven unreachable exactly. Can states approach them? |
| Direction | Chosen by a person on 2026-12-03: prove that a new law exists. No search for corners |
| In Lean | Nothing yet |
| Best results so far, in words | The stability bound `T1` holds, with a linear bound, for every state with `I(A:B\|C) = 0` (`I006`), and with `f(δ) = 2√δ` where `C` is correlated with `AB` only through classical labels (`I001`, `I002`, `I003`, each on its own class) or one defect is exactly zero (`I001`). The Zhang–Yeung inequality holds whenever one of the three conditional mutual informations of `A, B, C` is zero (`I006`). Each survived an attack by a model that did not write it. Part is prior work [P109] [P111] |
| What blocks the general case | Every lemma proposed so far that reduces `T1` to copying `C` is refuted (`I002`, `I003`, `I001` by `I004`), each by states with `Ing ≥ 0` |
| Lab queued | `lab-4`: does choosing which system to copy rescue the copy route? |
| Time left | To 2027-03-02 |

## What is decided

- **Three engines:** numerical work, ideas from several models kept apart, and Lean as the only
  judge (`AGENTS.md`, Architecture).
- **Aim at existence, through stability.** Excluding one unreachable corner from the closure proves
  a new law exists without writing it down. That needs one bound, the same at every dimension:
  the Ingleton expression can be only slightly negative when the two Markov defects are small, all
  relative to the size of the entropy vector (target `T1` in `experiments.md`). It cannot be
  linear in general. If true it excludes both corners: each violates `F_2 ≥ 0`.
- **Proof first.** The numerical engine only stress-tests a proposed step, on a laptop. It does not
  search for corners, and no machine is rented.
- **Four lemmas are closed.** Each asked for copies of `C` for every state under one uniform
  budget, and each fell to an explicit family with `Ing ≥ 0` (journal, `lab-2` and `lab-3`).
  That refutes those lemmas only. One weakening of the last is not refuted (`I004`, Attack).

## The next question

`lab-4`, proposed and not started: the families that defeat copies of `C` over `AB` lie on a face
where copying `B` over `AC` works. Does the freedom to choose the direction rescue the route, or
does some family defeat all three directions? Independently, the exact identities behind the
round's proofs are finite claims and can go to the Lean referee first.

# Executive summary

As of 2026-12-03, after `lab-0` and the choice of direction. Rewritten at the end of every lab.
Read this first.

## Where we stand

| | |
| --- | --- |
| The question | Do four-party quantum states obey an entropy inequality beyond strong subadditivity? |
| Answer so far | Unknown. Nothing has been proven or computed here yet |
| The question, sharpened | The known cone has eight families of corners. Six are reached. Two (R7, R8) are proven unreachable exactly. Can states approach them? |
| Best trusted result | The survey: 108 sources. Of 20 sentences sampled by the registered rule and checked independently, 20 were supported |
| Direction | Chosen by a person on 2026-12-03: prove that a new law exists. No search for corners |
| Lab running | `lab-2`, the first round of proof routes |
| Time left | To 2027-03-02 |

## What is decided

- **Three engines:** numerical work, ideas from several models kept apart, and Lean as the only
  judge (`AGENTS.md`, Architecture).
- **Aim at existence, through stability.** Excluding one unreachable corner from the closure proves
  a new law exists without writing it down. That needs one bound, the same at every dimension:
  the Ingleton expression can be only slightly negative when the two Markov defects are small, all
  relative to the size of the entropy vector (target `T1` in `experiments.md`). It cannot be
  linear: a classical six-atom family refutes the 2004 linear conjecture (journal, `lab-0`).
- **Proof first.** The numerical engine only stress-tests a proposed step, on a laptop. It does not
  search for corners, and no machine is rented.
- **Build on what exists:** the Lean library that already has strong subadditivity, and the tool
  that already finds certificates.

## The next question

`lab-2`: can a route to `T1` survive attack, and on which restricted class of states can the bound
be proven first? The classical version of `T1` is a theorem (Matveev and Romashchenko), proven
with a lemma that has no known quantum version. However, `T1` may be false: in the classical
theory some conditional inequalities hold for every distribution and still fail in the limit
(Kaced and Romashchenko). Therefore every route is attacked from both sides: for a gap in the
proof, and for a sequence of states whose normalized defects tend to zero while the normalized
Ingleton expression stays below a fixed negative number.

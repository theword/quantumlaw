# Executive summary

As of 2026-12-03, after `lab-2`. Rewritten at the end of every lab. Read this first.

## Where we stand

| | |
| --- | --- |
| The question | Do four-party quantum states obey an entropy inequality beyond strong subadditivity? |
| Answer so far | Unknown |
| The question, sharpened | The known cone has eight families of corners. Six are reached. Two (R7, R8) are proven unreachable exactly. Can states approach them? |
| Direction | Chosen by a person on 2026-12-03: prove that a new law exists. No search for corners |
| Best result so far | An argument in words, not yet in Lean: the stability bound `T1` holds, with `f(δ) = 2√δ`, on states where `C` is correlated with `AB` only through classical labels, and on states with one defect exactly zero. Written three times independently and attacked three times without a break (`ideas/I001`, `I002`, `I003`). Part of it is prior work [P109] |
| What blocks the general case | Copying `C`. Two proposed lemmas for it are refuted; one stands (`I001`, the extension lemma) |
| Lab queued | `lab-3`: is that lemma true? |
| Time left | To 2027-03-02 |

## What is decided

- **Three engines:** numerical work, ideas from several models kept apart, and Lean as the only
  judge (`AGENTS.md`, Architecture).
- **Aim at existence, through stability.** Excluding one unreachable corner from the closure proves
  a new law exists without writing it down. That needs one bound, the same at every dimension:
  the Ingleton expression can be only slightly negative when the two Markov defects are small, all
  relative to the size of the entropy vector (target `T1` in `experiments.md`). It cannot be
  linear.
- **Proof first.** The numerical engine only stress-tests a proposed step, on a laptop. It does not
  search for corners, and no machine is rented.
- **A fifth system with small defect is more than `T1` asks.** Pure four-party states satisfy the
  target for free and still defeat such a system (journal, `lab-2`). A route must process `C` as
  well, or avoid a fifth system.

## The next question

`lab-3`: is the extension lemma of `I001` true? Its two-replica case alone would exclude R7, so it
is as hard as the open problem. First try to refute it, on the families that refuted the other two
lemmas and on locking-type states. Then try to prove it on the first class beyond classical
labels: `C` classical with `A` and `B` quantum.

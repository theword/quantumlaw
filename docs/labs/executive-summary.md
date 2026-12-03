# Executive summary

As of 2026-12-02, after `lab-0`. Rewritten at the end of every lab. Read this first.

## Where we stand

| | |
| --- | --- |
| The question | Do four-party quantum states obey an entropy inequality beyond strong subadditivity? |
| Answer so far | Unknown. Nothing has been proven or computed here yet |
| The question, sharpened | The known cone has eight families of corners. Six are reached. Two (R7, R8) are proven unreachable exactly. Can states approach them? |
| Best trusted result | The survey: 108 sources. Of 20 sentences sampled by the registered rule and checked independently, 20 were supported |
| Lab queued | `lab-1`, the stability curve |
| Time left | To 2027-03-02 |

## What is decided

- **Three engines:** numerical work, ideas from several models kept apart, and Lean as the only
  judge (`AGENTS.md`, Architecture).
- **Aim at existence, through stability.** Excluding one unreachable corner from the closure proves
  a new law exists without writing it down. That needs one bound, the same at every dimension, on
  the gap relative to the size of the entropy vector, going to zero with the two defects. It cannot
  be linear: a classical six-atom family refutes the 2004 linear conjecture (journal, `lab-0`).
- **Build on what exists:** the Lean library that already has strong subadditivity, and the tool
  that already finds certificates.
- **No corner search, no rented machine,** until a strategy passes the gates in `experiments.md`.

## The next question

`lab-1`: for local dimensions 2, 3 and 4, how large can the Linden–Winter gap be for a given size
of the two Markov defects, and does that curve move as the dimension grows? A curve that holds
still points to a provable stability bound. A curve that climbs decides nothing by itself: rising
curves can sit under one bound. Uniform stability fails only if some sequence of states has
normalized defects tending to zero while its normalized gap stays above a fixed positive number.
A gap that stays negative, as for a Bell pair on `AB`, is no counterexample: the bound is one-sided.

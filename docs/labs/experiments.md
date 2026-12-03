# Experiments: the register

Every lab, claim, forecast and search strategy is registered here before its result is read. Rows
are never deleted. Nothing registered is edited afterwards; an amendment is a dated line beneath.

## Labs

| Lab | Question | State | Verdict |
| --- | --- | --- | --- |
| `lab-0` | What is already known about the four-party problem, and which attack is both new and plausible? | `done` | `C0-1` worked; the survey is the base for planning |
| `lab-1` | When the two Markov defects are small but not zero, how large can the Linden–Winter gap be, and does that depend on the local dimension? | `queued` | |

## lab-0: the survey

- **Registered:** 2026-12-02, before either survey file was read.
- **Method:** two independent literature errands write `docs/research/literature.md`,
  `docs/research/papers.md` and `docs/research/formal-tools.md`. The director reads both in full
  and checks a sample of claims against their sources before the files merge.
- **Budget:** no rented machine and no numerical search. Reading only.

### Claims

| Id | Type | Claim | Rule, written before the result |
| --- | --- | --- | --- |
| `C0-1` | decision | The survey is good enough to plan from | Number every sentence in `literature.md` that carries a `P` id, and take 20 evenly spaced through the file. `worked` if at most 1 of them is not supported by its source; `failed` if 4 or more; otherwise `inconclusive`, and the survey is repaired first |
| `C0-2` | exploration | Which side to attack first, and with what | no rule: it may only propose the question for `lab-1` |

### Forecasts

Each is a yes or no event. `F0-1` resolves only when the problem is settled; the others resolve
when the survey merges.

| Id | Event | Probability | Outcome |
| --- | --- | --- | --- |
| `F0-1` | A new unconstrained four-party inequality exists (the answer is "a new law") | 0.70 | unresolved |
| `F0-2` | The survey records at least one published numerical search for states that approach the unrealized corners | 0.65 | no |
| `F0-3` | The survey confirms that every corner not known to be realized violates the Ingleton inequality | 0.75 | yes |
| `F0-4` | The survey finds the open problem already stated formally in Lean, in a public repository | 0.20 | no |
| `F0-5` | The survey finds a published attempt to derive quantum entropy inequalities by automated search over extension steps (the "moves and certificates" design of this lab) | 0.35 | no |
| `F0-6` | The survey finds a claimed resolution of the four-party problem dated 2025 or 2026, by anyone | 0.10 | no |

**Reasons behind `F0-1`, written the same day.** For a new law: constrained inequalities already
hold on faces of the known cone, and in the classical story a constrained inequality came one year
before the unconstrained one; no state near the unrealized corners is known (from memory,
unchecked); recovery maps give a partial stand-in for copying. Against: the additivity conjecture
fell to high-dimensional random states that small numerical searches could not see, and twenty
years have produced no proof.

### Results, 2026-12-02

- **`C0-1`: worked.** An independent checker (a different model from the survey's author) opened the
  cited sources for the 20 sampled lines of `literature.md` (lines 125, 130, 136, 149, 160, 164, 179,
  187, 200, 208, 213, 224, 229, 241, 246, 255, 260, 270, 278, 287). 19 were supported, none was
  contradicted, and line 200 held no sourced claim to check. Four further claims the plan rests on
  were checked against their primary sources and hold. The checker's three corrections were applied
  to the survey.
- **`C0-2`** proposes `lab-1` (the journal has the reasons).
- **Forecasts:** `F0-2` no (searches tested candidate inequalities; none reports a distance to either
  unrealized corner). `F0-3` yes. `F0-4` no. `F0-5` no: one tool automates the certificate half and
  proves a five-party precursor, but nothing published searches over quantum extension steps. The
  event was worded loosely; a stricter wording would have been fairer to score. `F0-6` no.
  Brier score on the five resolved: 0.132.
- **Gate `G1` opened** on 2026-12-02 by the two lines above.

### Corrections, 2026-12-02 (after review)

- **`C0-1` was first scored on the wrong unit.** The rule registered above says sentences; the check
  recorded above sampled lines, and one sampled line held no claim. That check does not establish
  the registered verdict. The registered rule was then applied to the survey at commit `a687222`:
  every run of source ids from line 112 on, with the sentence immediately before it, is one unit
  (113 units), and units `round(k · 113 / 20)` for `k = 1 … 20` were taken (lines 126, 131, 139, 158,
  163, 179, 188, 204, 206, 209, 212, 215, 224, 230, 243, 253, 259, 270, 277, 287). A second
  independent checker opened the sources: **20 supported, none contradicted, none unchecked.**
  **`C0-1`: worked**, on this second check. `G1` stays open on it. The first check stands as extra
  evidence only.
- **Forecast outcomes are final only against the survey revision that merges.** A source found
  after the first scoring changes one of them: the survey now records a public numerical search
  aimed at the unrealized corners, dated 2 December 2026 (self-published, unreviewed). Therefore
  `F0-2` resolves **yes**, not no. With that, the Brier score on the five resolved forecasts is
  0.0715 (it was entered above as 0.132). The same source reports a registered Lean checker for one
  branch of the problem on an open-problems site; this has not been inspected, so `F0-4` stays no.
- **The refutation of the 2004 linear conjecture** recorded in the journal is another group's
  public result of 2 December 2026, confirmed here. It is not a claim of this lab.

## Gates

Numerical search and rented machines stay closed until these open, in order. A gate opens with a
dated line here that says what opened it.

| Gate | Opens when | State |
| --- | --- | --- |
| `G1` survey | `lab-0` is `done` and `C0-1` is `worked` | open |
| `G2` direction | a registered forecast, with reasons, says which side the next lab attacks | closed |
| `G3` novelty | a search strategy `S<nnn>` is registered with what it does that the cited prior searches did not, and a prediction of what it will find | closed |
| `G4` resources | a strategy past `G3` has a budget in dollars and hours, and a measured run on small sizes to size the machine from | closed |

Two kinds of numerical work are different, and only the first needs the gates:

| Kind | Purpose | Cost | Gate |
| --- | --- | --- | --- |
| Corner search | find states that approach an unrealized corner (evidence for "no new law") | large: high dimensions, a rented machine | `G1` to `G4` |
| Stress test | try to break one proposed inequality or move before anyone formalizes it | small: seconds, small dimensions | `G1` only; it is part of attacking an idea |

## Search strategies

None registered.

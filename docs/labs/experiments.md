# Experiments: the register

Every lab, claim, forecast and search strategy is registered here before its result is read. Rows
are never deleted. Nothing registered is edited afterwards; an amendment is a dated line beneath.

## Labs

| Lab | Question | State | Verdict |
| --- | --- | --- | --- |
| `lab-0` | What is already known about the four-party problem, and which attack is both new and plausible? | `running` | |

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
| `F0-2` | The survey records at least one published numerical search for states that approach the unrealized corners | 0.65 | |
| `F0-3` | The survey confirms that every corner not known to be realized violates the Ingleton inequality | 0.75 | |
| `F0-4` | The survey finds the open problem already stated formally in Lean, in a public repository | 0.20 | |
| `F0-5` | The survey finds a published attempt to derive quantum entropy inequalities by automated search over extension steps (the "moves and certificates" design of this lab) | 0.35 | |
| `F0-6` | The survey finds a claimed resolution of the four-party problem dated 2025 or 2026, by anyone | 0.10 | |

**Reasons behind `F0-1`, written the same day.** For a new law: constrained inequalities already
hold on faces of the known cone, and in the classical story a constrained inequality came one year
before the unconstrained one; no state near the unrealized corners is known (from memory,
unchecked); recovery maps give a partial stand-in for copying. Against: the additivity conjecture
fell to high-dimensional random states that small numerical searches could not see, and twenty
years have produced no proof.

## Gates

Numerical search and rented machines stay closed until these open, in order. A gate opens with a
dated line here that says what opened it.

| Gate | Opens when | State |
| --- | --- | --- |
| `G1` survey | `lab-0` is `done` and `C0-1` is `worked` | closed |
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

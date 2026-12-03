# quantumlaw

Instructions for every agent, and every person, who works in this repository. Coding agents that
read `AGENTS.md` pick this file up on their own; keep it the single instructions file.

## Summary

quantumlaw is an open lab with one question: **do four-party quantum states obey an entropy law
that does not follow from strong subadditivity?** It attacks the question with numerical search,
language models that propose ideas, and the Lean 4 proof checker as the only judge.

Status (2026-12-02): started today. There is no code and no Lean project yet; the literature survey
is being written. The lab is time-boxed: it stops on **2027-03-02** whatever it has found, and
writes down what it learned.

## The objective

For a quantum state on four finite-dimensional systems A, B, C, D, take the von Neumann entropy of
each of the 15 non-empty groups of systems. Every known inequality among those 15 numbers that
holds for all states follows from strong subadditivity, `S(AB) + S(BC) ≥ S(B) + S(ABC)` (Lieb and
Ruskai, 1973). Whether another one exists has been open since about 2004.

Both answers are possible, and either one settles the question:

| Answer | What it means | What proves it |
| --- | --- | --- |
| **A new law** | the known inequalities are incomplete | one new inequality, with a proof that it holds for every state and a certificate that it does not follow from strong subadditivity |
| **No new law** | the known inequalities are the whole rulebook | quantum states whose entropies approach every corner (extreme ray) of the cone that strong subadditivity cuts out |

The lab never assumes which answer is true. A week that only attacks one side says so in its plan.

**What we know and where it is written:** `docs/research/literature.md` (the mathematics),
`docs/research/papers.md` (every source, with an id) and `docs/research/formal-tools.md` (Lean
libraries and how recent machine-assisted proofs were run). Search these before proposing an idea:
an idea that is already in the literature is cited, not reinvented.

## Definition of done

The question is settled when **all** of these hold. Until then every result is a stepping stone and
is called one.

1. The claim is a theorem in Lean 4 whose statement is the one in the frozen statement file
   (Architecture, "The referee"), unchanged.
2. Lean's kernel accepts the proof, and `#print axioms` lists only `propext`, `Classical.choice`
   and `Quot.sound`. No `sorry`, no added axiom, no `native_decide`.
3. A second, independent checker accepts the same proof.
4. For "a new law": a machine-checked certificate that the inequality is not a consequence of
   strong subadditivity (a point of the strong-subadditivity cone that violates it).
5. A person who knows the field has read the statement and agrees it says what we claim.

**Stepping stones count, and are recorded as what they are:** the open problem stated in Lean; a
known result formalized for the first time; a new inequality for a restricted class of states; a
sharper numerical bound on how near a state can come to an unrealized corner; a proof technique
shown, with a reason, not to work.

## Architecture

Three engines, each with one job. An idea becomes a result only by passing through all three.

```text
   SEARCH (numbers)             IDEAS (models)                REFEREE (Lean)
   find states, test    ──▶     propose lemmas and    ──▶     accept or reject
   candidate laws               proof routes                  every step
        ▲                            │                             │
        └────────── what failed, and why, goes back ◀──────────────┘
```

- **Search** is ordinary numerical code. It hunts for states that break a candidate inequality or
  approach an unrealized corner. A number from Search is evidence, never a proof.
- **Ideas** are written by language models and by people. An idea is a claim plus a route to prove
  it. It is worth nothing until the referee accepts it.
- **The referee** is Lean 4. It is the only engine whose "yes" counts.
  - **The frozen statement file** holds the exact theorems the lab is trying to prove. A person
    approves it; agents never edit it. A proof counts only against that file, so nobody can win by
    quietly proving something easier.
  - **A model's Lean file is hostile code.** Lean can run arbitrary programs while it compiles.
    Model-written Lean compiles only inside a sandbox that holds no secrets and no network.
  - **Two kinds of claim, two referees.** The problem splits into a finite half and an analytic
    half, and they need different checkers:

    | Kind of claim | Examples | Needs | Referee |
    | --- | --- | --- | --- |
    | Finite and exact | the corners of the strong-subadditivity cone; a certificate that an inequality does not follow from strong subadditivity; the entropies of a stabilizer state | core Lean: integers and rationals | a core-Lean referee: the proof imports nothing, compiles in a sandbox, `leanchecker` replays every proof term in the kernel, and a checker confirms the sealed statement and the three standard axioms |
    | Analytic | the theorem itself: every density matrix, real logarithms | Mathlib | a Mathlib checker (not set up yet, 2026-12-02) |

    Core Lean has no real numbers, so "for every density matrix" cannot be stated without Mathlib.
    The finite half can, and that keeps its proofs small and cheap to replay anywhere.

### Many minds, kept apart

The lab uses several different models on purpose. Different models fail in different places, but
only while they have not read each other.

- **Independent first, then shared.** Every model answers the same brief alone, without seeing
  another's answer. Only after all have answered does anyone read the others.
- **Vary the framing as well as the model.** The same question is put from different fields
  (matrix analysis, representation theory, classical information theory, holography, operator
  algebras). Record the model and the framing with the idea.
- **Another model attacks it.** An idea is criticized by a model that did not write it, briefed
  with the idea alone and never the author's reasoning.
- **One directs.** One session chooses the week's question, writes the briefs and judges the
  ideas; it does not grade its own.

## Ids and states

Every object has an id that never changes. `docs/labs/experiments.md` is the register.

| Object | Id | Example |
| --- | --- | --- |
| Source in the literature | `P<nnn>` | `P014` |
| Idea (a claim plus a route) | `I<nnn>` | `I007` |
| Lemma in Lean | `L<nnn>`, also the Lean name's suffix | `L023` |
| Candidate inequality | `Q<nnn>` | `Q002` |
| Lab, claim, forecast | `lab-<n>`, `C<n>-<k>`, `F<n>-<k>` | `lab-3`, `C3-1`, `F3-2` |

An idea is in one state at a time:

| State | Means | Can move to |
| --- | --- | --- |
| ○ `proposed` | written down, not yet attacked | `attacked`, `parked` |
| ◐ `attacked` | another model has criticized it and it survived | `formalizing`, `refuted`, `parked` |
| ◐ `formalizing` | its lemmas are being written in Lean | `proven`, `refuted`, `parked` |
| ● `proven` | every lemma is accepted by the referee | (final) |
| ✕ `refuted` | a counterexample or a flaw is recorded, with its source | (final) |
| ◆ `parked` | set aside, with the reason and what would revive it | `proposed` |

A refuted idea is kept, with its counterexample. Knowing why a route fails is a result.

## Research rules

1. **A proof is what Lean accepts.** An argument in words is an idea, however convincing.
2. **Predict, then run.** Every lab registers its question, its claims and its forecasts, each
   forecast with a probability, before any result is read. Nothing registered is edited
   afterwards; an amendment is a dated addition. The lab scores its forecasts when it ends (Brier).
3. **Numbers carry their error.** A numerical "violation" or "no violation" states the dimensions,
   the state family, the optimizer, the seeds and the precision. A claimed counterexample is
   re-checked with exact or interval arithmetic before anyone believes it.
4. **Cite or mark.** A fact about the literature carries a `P` id. A fact from memory is marked
   "from memory, unchecked" until it has one.
5. **Never fool ourselves about novelty.** Before calling anything new, search the literature
   register and the web for it, and say what was searched.
6. **Keep failures.** Failed ideas, failed searches and rejected Lean stay in the repository.
7. **One question per lab,** the one the last journal entry named in "Next".

## The lab record

Each lab (one question, one registered plan, one write-up) leaves its record in `docs/labs/`:

| File | Written | What it is |
| --- | --- | --- |
| `experiments.md` | before a run | the register: id, question, claims, forecasts with probabilities, the rule that decides, the state, the verdict. Rows are never deleted |
| `lab-events.jsonl` | by the code, while it runs | every fact as it lands. Append-only: a correction is a new row |
| `lab-results.csv` | built from the events | one flat row per result. Never edited by hand |
| `journal.md` | after a run | one dated entry per lab: Ran, Found, forecasts against results, What it means, Next |
| `executive-summary.md` | rewritten each lab | one page: where we stand, the best trusted result, the next question. Read it first |
| `feedback.md` | by people, any time | notes on a lab, dated, newest first. The next plan answers each one |

## Folder structure

Only the first two rows exist on 2026-12-02. The rest is the planned layout; create a folder when
its first file is written.

| Path | Holds |
| --- | --- |
| `AGENTS.md`, `README.md` | this file, and one paragraph for people |
| `docs/research/` | `literature.md`, `papers.md`, `formal-tools.md`. Links and ids only: never PDFs |
| `docs/labs/` | the lab record, and one page per lab |
| `docs/plan.html` | the plan, for people |
| `lean/` | the Lean project: the frozen statement file, the lemmas, the proofs |
| `search/` | numerical search (Python: uv, `ruff format`, `ruff check`, `mypy --strict`) |
| `ideas/` | one Markdown file per idea, named by its id |

The root holds `README.md`, `AGENTS.md`, `LICENSE` and, once releases start, `CHANGELOG.md`. Every
other doc goes in `docs/`.

## Install

Nothing to install yet (2026-12-02). When the Lean project exists, its toolchain is pinned in
`lean/lean-toolchain` and its Mathlib commit in `lean/lake-manifest.json`.

## Run

Nothing runs yet (2026-12-02).

## Test

No tests yet (2026-12-02). When code exists: every piece of `search/` has unit tests with
hand-computed answers and a golden regression fixture, and the referee has a test that a
known-false statement is rejected and a `sorry` is refused.

## Deployment map

Nothing is deployed. The lab is a repository: its results are the files in it.

## Contributing

- `master` is the default branch. Work on a branch; it returns through a pull request with a
  Conventional Commit title (`feat: …`, `fix: …`, `docs: …`).
- This repository is public. Keep names, accounts, machine names, home paths and anything else
  private out of files, commits, issues and pull requests.
- No AI attribution lines in commits or pull requests.
- **The license is copyleft: GPL-3.0-or-later.** Anyone may use, change and share this work, and
  whatever they build from it and distribute must be open under the same license. A contribution
  is offered under that license. Code taken from elsewhere must have a license that allows this
  (Apache-2.0 and MIT do; say where it came from).

# quantumlaw

Instructions for every agent, and every person, who works in this repository. Coding agents that
read `AGENTS.md` pick this file up on their own; keep it the single instructions file.

## Summary

quantumlaw is an open lab with one question: **do four-party quantum states obey an entropy law
that does not follow from strong subadditivity?** It attacks the question with numerical search,
language models that propose ideas, and the Lean 4 proof checker as the only judge.

Status (2026-12-04): the survey is done and two rounds of ideas are filed and attacked. The first
Lean claims are checked: 24 finite facts under those ideas (`lean/finite/`), each `proven` by a
core-Lean referee on a statement read by a model, not approved by a person. They are facts about
integers. No claim about quantum states is in Lean. There is no search code. The lab is
time-boxed: it stops on **2027-03-02** whatever it has found, and writes down what it learned.

## The objective

For a quantum state on four finite-dimensional systems A, B, C, D, take the von Neumann entropy of
each of the 15 non-empty groups of systems. Every known homogeneous linear inequality among those
15 numbers that holds for all states, with no side conditions, follows from strong subadditivity,
`S(AB) + S(BC) ≥ S(B) + S(ABC)` (Lieb and Ruskai, 1973), and its purified form, weak monotonicity.
Whether another one exists has been open since Pippenger posed the question in 2002 to 2003.

The question is about the **closure** of the set of entropy vectors (`registry/conventions.md`,
"Inequalities"). Results that are already known do not answer it: inequalities that hold under
side conditions, restrictions near zero that are not homogeneous, and the proof that two corners
cannot be reached exactly.

Both answers are possible, and either one settles the question:

| Answer | What it means | What proves it |
| --- | --- | --- |
| **A new law** | the known inequalities are incomplete | one new inequality, with a proof that it holds for every state and a certificate that it does not follow from strong subadditivity; **or** a proof that a non-zero point of the known cone lies outside the closure, from which a separating inequality follows because the closure is a convex cone |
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
3. A second kernel, implemented separately from Lean's own, accepts the same exported proof.
   Replaying the proof in Lean's kernel again is a useful check and is not this one.
4. For "a new law": a machine-checked certificate that the inequality is not a consequence of
   strong subadditivity (a point of the known cone that violates it). For the existence route:
   a machine-checked proof that a named non-zero point of the known cone is outside the closure,
   and of the separating-hyperplane step.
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

Every engine speaks one coordinate system, defined once in `registry/conventions.md`: the 15
groups as bitmasks, the entropy vector, how an inequality is written, and every id.

### The design bet: moves and certificates

A plain numerical search over small states would repeat what the literature has already done.
The lab is built around a different shape of proof:

```text
   a new law   =   a few MOVES                  +   one CERTIFICATE
                   analytic facts, true for         finite arithmetic showing the law
                   every quantum state,             follows from instances of the moves
                   each proven once (Mathlib)       (core Lean checks it in seconds)
```

- **A move** (`M<nnn>`) is a fact about the entropies of a state and of a state built from it.
  Every instance of strong subadditivity is a move. Classical information theory has one more,
  copying a variable, and every classical law beyond Shannon's is that move plus a certificate.
  Quantum states cannot be copied, so the open problem becomes: **which moves are legal for
  quantum states, and are they strong enough?**
- **A certificate** is a list of move instances with non-negative weights that add up to the
  candidate inequality. Finding one is a finite search; checking one needs integers only.
- **Why this shape:** it turns most of the work into combinatorial search, which machines do well
  and the referee checks cheaply, and it leaves the rare hard step (a new move) small and exact
  enough to attack on its own. A proposed move is stress-tested with numbers before anyone spends
  Lean time on it.
- This is the lab's working bet, not a known result. Whether it has been tried for quantum states
  is forecast `F0-5` in `docs/labs/experiments.md`; the survey decides.

### The engines

- **Search** is ordinary numerical code. It hunts for states that break a candidate inequality or
  approach an unrealized corner. A number from Search is evidence, never a proof. **Search is
  gated:** no corner search and no rented machine before a strategy is registered as new
  (`docs/labs/experiments.md`, "Gates"). Stress-testing one proposed inequality or move is small
  work and belongs to attacking an idea.
- **Ideas** are written by language models and by people. An idea is a claim plus a route to prove
  it. It is worth nothing until the referee accepts it.
- **The referee** is Lean 4. It is the only engine whose "yes" counts.
  - **The frozen statement file** holds the exact theorems the lab is trying to prove: the final
    target. A person who knows the field approves it; agents never edit it. A proof counts only
    against that file, so nobody can win by quietly proving something easier. A finite stepping
    stone has its own frozen statement, which may count inside the lab on a model's reading
    (`docs/contracts/claim-package.md`, "Who approved the statement").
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
  - **The lab depends on a contract, not on one referee.** What a claim looks like, the six checks
    and the verdict's fields are in `docs/contracts/claim-package.md`. Any checker that honors it
    can serve.

### Where each engine runs

| Engine | Runs on | Why |
| --- | --- | --- |
| Ideas | the director's own machine | the models are signed in there, and nowhere else |
| Referee, finite claims | a core-Lean referee | it holds no secrets, so hostile code can compile there |
| Referee, analytic claims | a Mathlib checker, not set up yet | it needs Mathlib and the memory to load it |
| Search | a rented spot machine, and only past the gates | cores by the hour, stopped when idle |

A machine that compiles model-written Lean never holds a credential, and a machine that holds one
never compiles model-written Lean.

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

Every object has an id that never changes: a source `P<nnn>`, a corner `R<nnn>`, a candidate
inequality `Q<nnn>`, a move `M<nnn>`, an idea `I<nnn>`, a lemma `L<nnn>`, a search strategy
`S<nnn>`. The full table, and where each kind lives, is in `registry/conventions.md`. Labs, claims
and forecasts are `lab-<n>`, `C<n>-<k>` and `F<n>-<k>`, registered in `docs/labs/experiments.md`.
A referee control, a package known to be bad that the referee must refuse, is `K<n>-<k>`.

An idea is one file in `ideas/`, started from `ideas/TEMPLATE.md`, and is in one state at a time:

| State | Means | Can move to |
| --- | --- | --- |
| ○ `proposed` | written down, not yet attacked | `attacked`, `refuted` (its first attack supplies a counterexample or a flaw), `parked` |
| ◐ `attacked` | another model has criticized it and it survived | `formalizing`, `refuted`, `parked` |
| ◐ `formalizing` | its lemmas are being written in Lean | `proven`, `refuted`, `parked` |
| ● `proven` | every lemma is accepted by the referee on a statement approved for that use (`docs/contracts/claim-package.md`, "Who approved the statement"); where the approval is a model's reading, the idea's file says so | (final) |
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
| `lab-events.jsonl` | by the code, while it runs | every fact as it lands, each row with the envelope of `docs/contracts/claim-package.md` ("What comes out"). Append-only: a correction is a new row that names the one it replaces |
| `lab-results.csv` | built from the events | one flat row per result. Never edited by hand |
| `journal.md` | after a run | one dated entry per lab: Ran, Found, forecasts against results, What it means, Next |
| `executive-summary.md` | rewritten each lab | one page: where we stand, the best trusted result, the next question. Read it first |
| `feedback.md` | by people, any time | notes on a lab, dated, newest first. The next plan answers each one |

## Folder structure

Each folder answers one question. The rows marked "planned" do not exist yet (2026-12-02): create
a folder when its first file is written, never before.

```text
quantumlaw/
├── AGENTS.md  README.md  LICENSE
├── registry/            what are the nouns?       conventions.md; later corners, candidates, moves
├── docs/
│   ├── research/        what is known?            the survey and the register of sources
│   ├── contracts/       how do engines talk?      claim-package.md
│   ├── labs/            what did we do and learn? the lab record
│   └── plan.html        what is the plan?         planned
├── ideas/               what are we trying?       one file per idea, from TEMPLATE.md
├── lean/                what is proven?
│   ├── finite/            core Lean only: one folder per claim, L<nnn>/Statement.lean and Proof.lean
│   ├── controls/          known-bad packages the referee must refuse, K<n>-<k>/
│   └── analytic/          Mathlib: the frozen statement file, the moves   planned
└── search/              what do the numbers say?  planned, and gated
```

| Path | Holds | Rule |
| --- | --- | --- |
| `registry/` | the shared nouns as exact data | integers and fractions only; every engine reads from here and none restates it |
| `docs/research/` | `literature.md`, `papers.md`, `formal-tools.md` | links and ids only: never PDFs |
| `docs/contracts/` | the seams between engines | a contract changes in its own pull request, before the code that uses it |
| `docs/labs/` | the lab record, and one page per lab | registered rows are never edited |
| `ideas/` | one Markdown file per idea, named by its id | a refuted idea stays, with its counterexample |
| `lean/finite/` | claims that need integers and fractions only, one folder per claim | imports nothing outside core Lean, so any core-Lean referee can check it; a `Statement.lean` is frozen by its hash in `docs/labs/` |
| `lean/controls/` | packages that are wrong on purpose, one folder per control | a control is registered with its expected result before it is sent; a `proven` on one voids every `proven` of that referee version (`docs/contracts/claim-package.md`, "Controls") |
| `lean/analytic/` | claims about every quantum state | pins its Mathlib commit; holds the frozen statement file |
| `search/` | numerical code (Python: uv, `ruff format`, `ruff check`, `mypy --strict`) | writes events, never the registry |

**Dependencies point one way.** `registry/` and `docs/contracts/` depend on nothing. `lean/`,
`search/` and `ideas/` depend on them and never on each other: they meet only through the registry
and the lab's events.

The root holds `README.md`, `AGENTS.md`, `LICENSE` and, once releases start, `CHANGELOG.md`. Every
other doc goes in `docs/`.

## Install

Nothing to install yet (2026-12-02). When the Lean project exists, its toolchain is pinned in
`lean/lean-toolchain` and its Mathlib commit in `lean/lake-manifest.json`.

## Run

Nothing runs yet (2026-12-02).

## Test

No test suite yet (2026-12-04): the repository holds no code. When code exists: every piece of
`search/` has unit tests with hand-computed answers and a golden regression fixture. The referee
is tested from outside by the controls in `lean/controls/`: a known-false statement, a `sorry`,
a proof of another claim and an added axiom, each of which it must refuse.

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

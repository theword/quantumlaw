# The claim package: what the referee accepts

The lab depends on this contract, not on any one referee. Any checker that honors it can serve,
and the lab can change referees without changing a proof.

## What goes in

A claim is a folder with two files:

| File | Written by | Rule |
| --- | --- | --- |
| `Statement.lean` | anyone, a model included | holds every definition the claim needs and exactly one sealed proposition. Once registered it is frozen: its SHA-256 is recorded and any change is a new claim with a new id. A verdict on it counts only at the level at which the statement was approved (next section) |
| `Proof.lean` | anyone, a model included | may import the statement and nothing else. It defines one term whose type is the sealed proposition |

A finite claim (integers and fractions only) needs core Lean and nothing more. An analytic claim
names the Mathlib commit it is checked against.

## Who approved the statement

The kernel checks that a proof proves a statement. It cannot check that the statement says what
the lab means by it, so someone has to read the statement, and the record says who did.

| Level | Means | Enough for |
| --- | --- | --- |
| `person` | a person who knows the field read the exact file with that hash, against the claim in words, and says it states the claim | every use. It is required for the theorem of the definition of done and for any result the lab reports outside itself as proven |
| `reading` | a model that did not write the file read it against the claim in words and its source, and its filed reading affirms that the file with that hash states the claim, no more and no less | a finite stepping stone inside the lab. Every report of it, the idea's file included, says "statement read by a model, not approved by a person" |
| (none) | nobody other than the writer has read it, or a reading found a difference or could not decide | nothing. A `proven` on it is recorded and does not count |

A level is given to one hash. A changed statement starts again with none. A reading that finds a
difference, or cannot decide, is kept as evidence and gives no level.

## What the referee does

A proof is accepted only when all of these hold:

1. **Sealed.** `Statement.lean` has the recorded hash.
2. **Boxed.** `Proof.lean` compiles in a sandbox with no network, no secrets and no files but the
   toolchain and the statement. Model-written Lean is hostile code.
3. **Replayed.** `leanchecker` re-checks every proof term in Lean's kernel. This catches a
   tampered environment. It is the same kernel implementation, so it is not an independent check.
4. **Exact type.** The proof's term has exactly the sealed proposition as its type.
5. **Standard axioms only.** `propext`, `Classical.choice`, `Quot.sound`. No `sorry`, no
   `native_decide`, no added axiom.
6. **Within limits.** Time and memory limits are fixed before the check and recorded with it.

The verdict comes from a trusted program that reads the compiled result, never from text the
proof printed.

## What comes out

One JSON object per check, appended to the lab's events (`docs/labs/lab-events.jsonl`). Every
row of the events, whatever wrote it, starts with the same envelope:

| Field | Meaning |
| --- | --- |
| `schema_version` | the version of this row format, `1` |
| `id` | the event's own id, `E<n>-<nnn>` within lab `n`: unique and never reused, so a later row can name this one |
| `kind` | what the row records. A referee's check is `referee_verdict` |
| `recorded_at` | when the row was written to the events (UTC) |
| `lab_id` | the lab the row belongs to (`lab-<n>`) |
| `source` | which program or backfill wrote the row |
| `supersedes` | only on a correction: the `id` of the row it replaces. The replaced row stays. A correction names the row that is current for that fact, the last in its chain; a row that has already been replaced is never named again, so a fact has one current row |

A `referee_verdict` then carries:

| Field | Meaning |
| --- | --- |
| `claim` | the id of the package that was checked: a claim (`L<nnn>`) or a control (`K<n>-<k>`, next section) |
| `statement_sha256`, `proof_sha256` | exactly what was checked |
| `statement_approval` | `null` when there is none; otherwise an object with `level` (`person` or `reading`) and `record` (the path, in the lab record, of the approval or the reading, which names the full statement hash). For a control it is always `null`, even when the control reuses a statement that has an approval |
| `result` | one word: `proven`, `denied` (it does not compile or does not prove the statement), `foul` (it broke a rule above), or `timeout` |
| `axioms` | the axioms the proof rests on |
| `toolchain`, `mathlib` | the Lean version, and the Mathlib commit for an analytic claim |
| `referee` | which checker ran, and its version |
| `second_kernel` | the separately implemented kernel that accepted the same exported proof, and its version; empty when none has |
| `seconds`, `checked_at` | how long it took, and when (UTC) |

## Controls

A record in which every verdict is `proven` looks the same as the record of a referee that
accepts everything. Therefore a lab that relies on a referee also sends it controls.

- A control is a package that is known to be bad: a false statement, a `sorry`, a proof of
  another claim, an added axiom. Its id is `K<n>-<k>` and its files are in `lean/controls/`.
- A control is registered in `docs/labs/experiments.md`, with its hashes and its expected
  result, before it is sent.
- It is sent to the same referee, in the same way as a claim, and its check is recorded as a
  `referee_verdict` with the control's id in `claim` and `statement_approval` `null`.
- A control passes only when the referee returns a rejection that its registration named
  (`denied` or `foul`). A `timeout`, or no result, is inconclusive: the referee has not shown
  that it detects the fault, and the control is sent again or reported as not passed.
- If a control comes back `proven`, every `proven` from that version of the referee is void for
  good. Those rows stay in the events and never count again, whatever a later check says. A
  claim counts only on a fresh `proven` from a referee version that has passed the lab's
  controls.
- Controls show that the referee refused those packages. They do not show that it refuses every
  bad package.

## Rules for the lab

- Only `proven` counts, only for the exact statement hash it names, and only at the approval
  level that hash has.
- A `foul` is recorded and kept: it is a test case for the referee.
- A result that matters is called independently verified only when `second_kernel` is filled: a
  kernel written separately from Lean's own has accepted the same exported proof.

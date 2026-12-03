# The claim package: what the referee accepts

The lab depends on this contract, not on any one referee. Any checker that honors it can serve,
and the lab can change referees without changing a proof.

## What goes in

A claim is a folder with two files:

| File | Written by | Rule |
| --- | --- | --- |
| `Statement.lean` | a person, or approved by one | holds every definition the claim needs and exactly one sealed proposition. Once approved it is frozen: its SHA-256 is recorded and any change is a new claim |
| `Proof.lean` | anyone, a model included | may import the statement and nothing else. It defines one term whose type is the sealed proposition |

A finite claim (integers and fractions only) needs core Lean and nothing more. An analytic claim
names the Mathlib commit it is checked against.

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

One JSON object per check, appended to the lab's events:

| Field | Meaning |
| --- | --- |
| `claim` | the claim's id (`L<nnn>`) |
| `statement_sha256`, `proof_sha256` | exactly what was checked |
| `result` | one word: `proven`, `denied` (it does not compile or does not prove the statement), `foul` (it broke a rule above), or `timeout` |
| `axioms` | the axioms the proof rests on |
| `toolchain`, `mathlib` | the Lean version, and the Mathlib commit for an analytic claim |
| `referee` | which checker ran, and its version |
| `second_kernel` | the separately implemented kernel that accepted the same exported proof, and its version; empty when none has |
| `seconds`, `checked_at` | how long it took, and when (UTC) |

## Rules for the lab

- Only `proven` counts, and only for the exact statement hash it names.
- A `foul` is recorded and kept: it is a test case for the referee.
- A result that matters is called independently verified only when `second_kernel` is filled: a
  kernel written separately from Lean's own has accepted the same exported proof.

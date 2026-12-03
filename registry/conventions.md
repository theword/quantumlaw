# Conventions: one coordinate system

Every engine (numerical search, the ideas, both Lean packages) uses the coordinates below. They are
defined here and nowhere else, so a vector written by one engine means the same thing to another.
Code never restates them: it reads or generates from this file's data, and a test checks the match.

## Parties and groups

| Thing | Convention |
| --- | --- |
| The four parties | `A`, `B`, `C`, `D`, as bits 1, 2, 4, 8 |
| A group of parties | its bitmask, 1 to 15 (`AB` = 3, `ACD` = 13, `ABCD` = 15) |
| The purifier | `E`, bit 16. A four-party state is the reduction of a pure state on `ABCDE` |
| The empty group | mask 0, with entropy 0. It is never a coordinate |

## The entropy vector

The entropy vector of a four-party state is `h`, with 15 entries, indexed by mask:

```text
mask   1  2  3   4  5   6   7    8  9   10  11   12  13   14   15
group  A  B  AB  C  AC  BC  ABC  D  AD  BD  ABD  CD  ACD  BCD  ABCD
```

- `h[X]` is the von Neumann entropy of the state reduced to the group `X`, with logarithms base 2.
- **Purification duality:** for a pure state on `ABCDE`, a group and its complement in `ABCDE` have
  the same entropy. Therefore the 15 entries above are all the entropies there are: a group that
  contains `E` has the entropy of its complement.

## Inequalities

An inequality is a vector `c` of 15 **integers**, read as `c · h ≥ 0`. It is stored with integer
coefficients whose greatest common divisor is 1.

For groups `X`, `Y`, `Z` that do not overlap, with `X` and `Y` not empty:

| Name | Statement | Note |
| --- | --- | --- |
| Strong subadditivity | `h[XZ] + h[YZ] − h[Z] − h[XYZ] ≥ 0` | `Z` empty gives subadditivity |
| Weak monotonicity | `h[XZ] + h[YZ] − h[X] − h[Y] ≥ 0` | strong subadditivity on the purified state |

The **known cone** is the set of vectors that satisfy every instance of both. The open problem is
whether the entropy vectors of quantum states fill it.

## Symmetry

Renaming the four parties (24 ways) maps entropy vectors to entropy vectors. Renaming all five,
purifier included (120 ways), does too, through purification duality. Two inequalities, corners or
candidates that differ only by such a renaming are **the same up to symmetry**, and the registry
stores one of them with the size of its family.

## Numbers

- The registry holds exact numbers only: integers and fractions written as `"p/q"`. Never a
  floating-point value.
- A numerical result (from search) is evidence and lives in the lab's events, with its precision.
  It enters the registry only after an exact or interval check.

## Ids

| Object | Id | Lives in |
| --- | --- | --- |
| Source in the literature | `P<nnn>` | `docs/research/papers.md` |
| Corner (extreme ray) of the known cone | `R<nnn>` | `registry/` |
| Candidate inequality | `Q<nnn>` | `registry/` |
| Move (an analytic fact proven once) | `M<nnn>` | `registry/`, proven in `lean/analytic/` |
| Idea | `I<nnn>` | `ideas/` |
| Lemma in Lean | `L<nnn>` | `lean/` |
| Search strategy | `S<nnn>` | `docs/labs/experiments.md` |

An id is never reused and never changes, even when the object is refuted or parked.

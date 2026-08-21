# quantity-contracts

Nickel contract vocabulary for values that carry physical or semantic meaning.

The stack writes configuration, policy, and contracts in Nickel. Many values carry
meaning that a bare number erases: a duration, a byte size, a rate, a coordinate,
an opacity, a budget, a threshold. This component provides typed Nickel contracts
that keep named meaning, physical dimension, unit, and affine character separate,
and reject values whose meaning is absent, ambiguous, or silently converted.

This is an authoring-only component. It provides contracts and validation. It does
not evaluate unit algebra, and it does not claim cross-language equivalence. The
`kamacite` interchange boundary can preserve and move the declared values.

## Design source

The discipline follows the source study in the `mbrock/luv` workshop,
`wiki/quantities-and-measurement.org`:

- Keep dimension, meaning, unit, character, and representation separate.
- Reject operations whose values only share a representation.
- Treat a position as a point, not a displacement.
- Treat non-negativity as an explicit mark, never derived from an equation.
- Make interpretation an explicit step, never a silent promotion.

## Scope

- Named quantity specification contracts (meaning, dimension, unit, character).
- Point, absolute, and difference character with explicit non-negativity.
- Explicit unit and frame conversion.
- Meaning separation: equal dimension does not imply equal meaning.
- Positive and negative fixtures for every behavior.

## Out of scope

- Runtime unit algebra or an evaluator.
- A unit registry or SI vocabulary.
- Cross-language semantic equivalence claims.
- Changes to Nickel, Kamacite, or the runtime stack.

## Lifecycle

Use native Cairn lifecycle under `.cairn/`. See `AGENTS.md` for local notes.

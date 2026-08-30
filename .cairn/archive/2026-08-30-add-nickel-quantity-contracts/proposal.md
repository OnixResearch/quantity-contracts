## Why

The stack writes configuration, policy, and contracts in Nickel. Many values carry physical or semantic meaning: durations, byte sizes, rates, coordinates, opacities, budgets, and thresholds. A bare number cannot say whether it is a duration or a size, a point or a difference, a non-negative amount or a signed value.

The `mbrock/luv` workshop keeps a source study of semantic arithmetic at `wiki/quantities-and-measurement.org`. It keeps dimension, named meaning, unit, affine character, and representation separate, and it refuses operations that only share a representation. The practical adoption for this stack is not a runtime algebra. It is a Nickel contract vocabulary that makes meaning explicit at the authoring boundary.

No existing stack component owns quantity contracts for typed configuration. This component provides the Nickel authoring vocabulary. Kamacite can preserve and interchange the declared values through its quantity-preserving-envelopes change.

## What Changes

- Add a Nickel quantity-contract vocabulary: named specification, dimension, unit, and optional point, absolute, or difference character.
- Add explicit non-negativity and unit conversion marks.
- Reject bare numbers, forbidden character operations, silent conversion, and meaning swaps.
- Add positive and negative fixture coverage.
- Keep the component authoring-only with explicit non-claims.

## Impact

- **Files**: Nickel contract sources, fixtures, documentation, and this lifecycle package.
- **Testing**: Nickel format and contract validation, positive and negative fixtures, and Cairn validation and gates.
- **Dependencies**: none new. Source evidence: `mbrock/luv` `wiki/quantities-and-measurement.org` at `main`.
- **Consumers**: Kamacite quantity-preserving envelopes as the first declared consumer.

## Non-goals

- Runtime unit algebra or an evaluator.
- A canonical SI vocabulary or unit registry.
- Cross-language semantic equivalence claims.
- Changes to any existing stack component.

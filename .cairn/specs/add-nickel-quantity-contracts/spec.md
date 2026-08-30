# Add Nickel Quantity Contracts Specification

## Purpose

Defines the `add-nickel-quantity-contracts` capability.

## Requirements

### Requirement: Quantity contracts carry a named specification

r[quantity.contracts.specification] A quantity contract MUST bind a named meaning, a physical dimension, a unit, and an optional character. The contract MUST NOT accept a bare number without a specification.

#### Scenario: Specified value passes

r[quantity.contracts.specification.pass]
- GIVEN a value that carries a named quantity specification
- WHEN the contract validates the value
- THEN the value MUST pass

#### Scenario: Bare number fails

r[quantity.contracts.specification.fail]
- GIVEN a value with no quantity specification
- WHEN the contract validates the value
- THEN the value MUST fail with an explicit missing-specification error

### Requirement: Character is point, absolute, or difference

r[quantity.contracts.character] A quantity contract MAY declare one character: point, absolute, or difference. The contract MUST reject operations that the declared character forbids. Non-negativity MUST be an explicit contract mark and MUST NOT be inferred from a defining equation.

#### Scenario: Negated absolute fails

r[quantity.contracts.character.negate]
- GIVEN a contract declares a non-negative absolute
- WHEN a consumer negates the value
- THEN the contract MUST reject the negation

#### Scenario: Point plus point without meaning fails

r[quantity.contracts.character.point]
- GIVEN a contract declares a point
- WHEN a consumer adds two points with no declared operation
- THEN the contract MUST reject the addition

### Requirement: Unit conversion is explicit

r[quantity.contracts.conversion] Unit conversion MUST be an explicit contract operation that names the target unit. The contract MUST NOT silently convert and MUST NOT change named meaning during conversion.

#### Scenario: Declared conversion passes

r[quantity.contracts.conversion.declared]
- GIVEN a consumer converts a named quantity to a declared unit
- WHEN the conversion runs
- THEN the value MUST carry the target unit and the same named meaning

#### Scenario: Undeclared unit fails

r[quantity.contracts.conversion.undeclared]
- GIVEN a consumer compares values in different units with no declared conversion
- WHEN the comparison runs
- THEN the contract MUST fail with an explicit unit-mismatch error

### Requirement: Meaning is not dimension

r[quantity.contracts.meaning] A contract MUST treat named meaning as distinct from dimension. Two specifications with equal dimension MUST NOT be exchangeable without an explicit interpretation.

#### Scenario: Equal dimension, different meaning fails

r[quantity.contracts.meaning.swap]
- GIVEN two values share a dimension but have different named meanings
- WHEN one substitutes for the other with no interpretation
- THEN the contract MUST fail

### Requirement: The component is authoring-only

r[quantity.contracts.boundary] The quantity-contracts component MUST provide Nickel authoring vocabulary and validation contracts only. It MUST NOT claim runtime unit algebra, evaluator semantics, or cross-language equivalence.

#### Scenario: Overclaim fails

r[quantity.contracts.boundary.overclaim]
- GIVEN a consumer claims the contracts prove runtime unit algebra
- WHEN the claim boundary is checked
- THEN the claim MUST be refused unless a separate mechanism provides it

### Requirement: Positive and negative fixtures

r[quantity.contracts.verification] The component MUST ship positive and negative fixtures for specification, character, non-negativity, conversion, meaning separation, and the claim boundary.

#### Scenario: Focused contract matrix passes

r[quantity.contracts.verification.matrix]
- GIVEN the contracts, fixtures, and documentation are complete
- WHEN the focused validation runs
- THEN conforming values MUST pass as declared
- AND every bare-number, negated-amount, point-sum, silent-conversion, meaning-swap, or overclaim input MUST fail as declared

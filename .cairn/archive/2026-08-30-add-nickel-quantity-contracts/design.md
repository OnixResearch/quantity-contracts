## Context

Nickel is the stack's preferred configuration and contract language. No existing stack component owns quantity contracts for typed configuration. This component will provide quantity contracts as typed Nickel vocabulary.

The `mbrock/luv` wiki page `quantities-and-measurement.org` is the source evidence. It separates physical dimension, named meaning, unit, affine character, and representation, and it treats derivation and interpretation as different steps. This component adapts the separation into contracts, not into runtime machinery.

## Goals

- Make quantity meaning explicit in Nickel contracts.
- Reject values whose meaning is absent or ambiguous.
- Support point, absolute, and difference character with explicit non-negativity.
- Make unit conversion explicit.
- Keep the component small and authoring-only.

## Non-goals

- A Nickel evaluator or runtime.
- A unit registry or SI vocabulary.
- Arbitrary equivalence claims across languages.
- Any change to Nickel, Kamacite, or the runtime stack.

## Decisions

### Decision: Specification is mandatory

**Choice:** Every quantity contract binds a named meaning, a dimension, a unit, and an optional character. A bare number without a specification fails validation.

**Rationale:** Meaning must be declared before it can be checked.

### Decision: Character is bounded

**Choice:** A contract may declare one of point, absolute, or difference. Non-negativity is an explicit mark, never inferred from a defining equation.

**Rationale:** A light level is not a signed difference, and a position is not a displacement. Silent defaults hide that distinction.

### Decision: Conversion is explicit

**Choice:** Conversion names a target unit and does not change named meaning. Comparison across units requires a declared conversion.

**Rationale:** Undeclared conversion hides the most common boundary bugs.

### Decision: Meaning is not dimension

**Choice:** Equal dimensions do not make values exchangeable. Substitution needs an explicit interpretation.

**Rationale:** This mirrors luv's rejection of shared-representation arithmetic and matches the stack's claim-boundary culture.

### Decision: Authoring only

**Choice:** The component provides Nickel authoring vocabulary and validation contracts. It claims nothing about runtime algebra, evaluators, or cross-language equivalence.

**Rationale:** Kamacite owns interchange and receipts. This component owns the authoring vocabulary.

## Dependency Direction

```text
quantity-contracts (this component)
      |
      v
kamacite quantity-preserving envelopes (future adapter)
```

No new project dependencies.

## Decision Flow

```text
Nickel profile declares a quantity contract
  -> contract validates specification, character, and conversion
  -> authorized values export to the interchange boundary
  -> exports stay within the component's non-claims
```

## Adversarial Audit

The audit must try to show that the component:

- accepts a bare number;
- permits forbidden character arithmetic;
- infers non-negativity from an equation;
- converts units silently;
- exchanges equal-dimension values with different meaning;
- claims runtime algebra or cross-language equivalence.

Any successful counterexample blocks closeout.

## Risks and Trade-offs

- Mandatory specifications raise authoring cost. They are the point of the component.
- Strict conversion rules reject legitimate temporary shortcuts. Explicit conversion keeps them legal and visible.
- The component cannot prove runtime algebra. It must state that non-claim.

## Non-Claims

This component does not prove runtime unit algebra, evaluator correctness, physics validity, or arbitrary Nickel, Rust, or Steel semantic equivalence.

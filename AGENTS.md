# Agent Notes

## Product boundary

`quantity-contracts` owns Nickel contract vocabulary for values that carry physical
or semantic meaning. It is authoring-only.

The component owns typed contracts, explicit conversion marks, character and
non-negativity rules, meaning-separation checks, and positive and negative fixtures.
It does not evaluate unit algebra, and it does not claim cross-language equivalence.

`kamacite` owns interchange and receipts for the declared values. Nickel owns
evaluation semantics. Consumers retain runtime meaning, policy, and release
authority.

## Architecture

- `contracts/` holds the Nickel contract sources and the authoring vocabulary.
- `fixtures/` holds positive and negative validation cases together.
- Documentation records the claim boundary and the source evidence.

Keep the component small. Do not add an evaluator, a unit registry, runtime Rust,
or cross-language claims to this component.

## Configuration and identity

Use typed Nickel for human-authored contracts. Use BLAKE3 for any repository-owned
identities and receipts. Give every bound, threshold, and conversion policy a
named owner.

## Lifecycle and version control

Use native Cairn under `.cairn/` for accepted specs, active changes, and archives.
Write normative EARS requirements with positive and negative scenarios.

Use `jj` for version control. Do not open pull requests or force-push.

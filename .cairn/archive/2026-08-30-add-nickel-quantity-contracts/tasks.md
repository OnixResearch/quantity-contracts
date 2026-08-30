## Phase 1: Vocabulary

- [x] [serial] r[quantity.contracts.specification] Add the named quantity specification contract vocabulary.
- [x] [parallel] r[quantity.contracts.specification.pass] Add a positive fixture for a specified value.
- [x] [parallel] r[quantity.contracts.specification.fail] Add a fixture that must fail on a bare number.

## Phase 2: Character and meaning

- [x] [serial] r[quantity.contracts.character] Add point, absolute, and difference contracts with explicit non-negativity.
- [x] [parallel] r[quantity.contracts.character.negate] Add a fixture that must fail on a negated absolute.
- [x] [parallel] r[quantity.contracts.character.point] Add a fixture that must fail on unpermitted point addition.
- [x] [serial] r[quantity.contracts.meaning] Add meaning-separation checks with explicit interpretation.
- [x] [parallel] r[quantity.contracts.meaning.swap] Add a fixture that must fail on a silent meaning swap.

## Phase 3: Conversion and boundary

- [x] [serial] r[quantity.contracts.conversion] Add explicit unit conversion marks.
- [x] [parallel] r[quantity.contracts.conversion.declared] Add a positive fixture for a declared conversion.
- [x] [parallel] r[quantity.contracts.conversion.undeclared] Add a fixture that must fail on an undeclared unit mismatch.
- [x] [serial] r[quantity.contracts.boundary] Record the authoring-only claim boundary.

## Phase 4: Verification

- [x] [serial] r[quantity.contracts.verification] Add the focused positive, negative, and boundary matrix and run validation and gates.

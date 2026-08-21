## Phase 1: Vocabulary

- [ ] [serial] r[quantity.contracts.specification] Add the named quantity specification contract vocabulary.
- [ ] [parallel] r[quantity.contracts.specification.pass] Add a positive fixture for a specified value.
- [ ] [parallel] r[quantity.contracts.specification.fail] Add a fixture that must fail on a bare number.

## Phase 2: Character and meaning

- [ ] [serial] r[quantity.contracts.character] Add point, absolute, and difference contracts with explicit non-negativity.
- [ ] [parallel] r[quantity.contracts.character.negate] Add a fixture that must fail on a negated absolute.
- [ ] [parallel] r[quantity.contracts.character.point] Add a fixture that must fail on unpermitted point addition.
- [ ] [serial] r[quantity.contracts.meaning] Add meaning-separation checks with explicit interpretation.
- [ ] [parallel] r[quantity.contracts.meaning.swap] Add a fixture that must fail on a silent meaning swap.

## Phase 3: Conversion and boundary

- [ ] [serial] r[quantity.contracts.conversion] Add explicit unit conversion marks.
- [ ] [parallel] r[quantity.contracts.conversion.declared] Add a positive fixture for a declared conversion.
- [ ] [parallel] r[quantity.contracts.conversion.undeclared] Add a fixture that must fail on an undeclared unit mismatch.
- [ ] [serial] r[quantity.contracts.boundary] Record the authoring-only claim boundary.

## Phase 4: Verification

- [ ] [serial] r[quantity.contracts.verification] Add the focused positive, negative, and boundary matrix and run validation and gates.

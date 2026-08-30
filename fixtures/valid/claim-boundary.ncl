# r[verify quantity.contracts.boundary]
let Contracts = import "../../contracts/quantity.ncl" in
{
  runtime_unit_algebra = false,
  evaluator_correctness = false,
  physics_validity = false,
  cross_language_equivalence = false,
} | Contracts.ClaimBoundary

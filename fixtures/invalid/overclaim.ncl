# r[verify quantity.contracts.boundary.overclaim]
let Contracts = import "../../contracts/quantity.ncl" in
{
  runtime_unit_algebra = true,
  evaluator_correctness = false,
  physics_validity = false,
  cross_language_equivalence = false,
} | Contracts.ClaimBoundary

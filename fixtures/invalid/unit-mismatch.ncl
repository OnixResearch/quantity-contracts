# r[verify quantity.contracts.conversion.undeclared]
let Contracts = import "../../contracts/quantity.ncl" in
let Left = {
  specification = {
    meaning = "request timeout",
    dimension = "time",
    unit = "second",
    character = "difference",
  },
  value = 2,
  non_negative = true,
}
in
{
  left = Left,
  right =
    Left
    & {
      specification | force = Left.specification & { unit | force = "millisecond" },
      value | force = 2000,
    },
} | Contracts.Comparison

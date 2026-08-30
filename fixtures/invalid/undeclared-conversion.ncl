# r[verify quantity.contracts.conversion.undeclared]
let Contracts = import "../../contracts/quantity.ncl" in
let Source = {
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
  source = Source,
  target =
    Source
    & {
      specification | force = Source.specification & { unit | force = "millisecond" },
      value | force = 2000,
    },
  declared = false,
  target_unit = "millisecond",
} | Contracts.Conversion

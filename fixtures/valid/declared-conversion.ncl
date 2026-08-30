# r[verify quantity.contracts.conversion.declared]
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
let Target = {
  specification = Source.specification & { unit | force = "millisecond" },
  value = 2000,
  non_negative = true,
}
in
{
  source = Source,
  target = Target,
  declared = true,
  target_unit = "millisecond",
} | Contracts.Conversion

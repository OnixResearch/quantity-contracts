# r[verify quantity.contracts.specification.pass]
let Contracts = import "../../contracts/quantity.ncl" in
{
  specification = {
    meaning = "request timeout",
    dimension = "time",
    unit = "millisecond",
    character = "difference",
  },
  value = 250,
  non_negative = true,
} | Contracts.QuantityValue

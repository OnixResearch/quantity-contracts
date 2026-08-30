# r[verify quantity.contracts.meaning]
let Contracts = import "../../contracts/quantity.ncl" in
{
  source = {
    specification = {
      meaning = "network timeout",
      dimension = "time",
      unit = "millisecond",
      character = "difference",
    },
    value = 500,
    non_negative = true,
  },
  target_specification = {
    meaning = "process deadline",
    dimension = "time",
    unit = "millisecond",
    character = "difference",
  },
  interpretation = "use the network timeout as the process deadline",
} | Contracts.Substitution

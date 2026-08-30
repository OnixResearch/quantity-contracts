# r[verify quantity.contracts.meaning.swap]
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
  interpretation = null,
} | Contracts.Substitution

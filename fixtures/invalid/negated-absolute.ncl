# r[verify quantity.contracts.character.negate]
let Contracts = import "../../contracts/quantity.ncl" in
let Absolute = {
  specification = {
    meaning = "stored byte count",
    dimension = "information",
    unit = "byte",
    character = "absolute",
  },
  value = 12,
  non_negative = true,
}
in
{
  operand = Absolute,
  result = Absolute & { value | force = -12 },
} | Contracts.Negation

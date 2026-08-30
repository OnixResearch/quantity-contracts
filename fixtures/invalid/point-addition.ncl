# r[verify quantity.contracts.character.point]
let Contracts = import "../../contracts/quantity.ncl" in
let Point = {
  specification = {
    meaning = "horizontal position",
    dimension = "length",
    unit = "pixel",
    character = "point",
  },
  value = 4,
  non_negative = false,
}
in
{
  left = Point,
  right = Point,
  result = Point & { value | force = 8 },
  declared_operation = null,
} | Contracts.Addition

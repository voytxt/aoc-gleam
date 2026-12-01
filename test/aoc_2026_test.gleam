import aoc_2026/day01_1
import aoc_2026/day01_2
import simplifile

pub fn day01_test() {
  let assert Ok(input) = simplifile.read("input_2026/day01.txt")
  assert input |> day01_1.main == "84238448"
  assert input |> day01_2.main == "388672872"
}

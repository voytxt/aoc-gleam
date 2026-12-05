import aoc_2026/day01_1
import aoc_2026/day01_2
import aoc_2026/day02_1
import aoc_2026/day02_2
import aoc_2026/day03_1
import aoc_2026/day03_2
import aoc_2026/day04_1
import aoc_2026/day04_2
import aoc_2026/day05_1
import aoc_2026/day05_2
import simplifile

pub fn day01_test() {
  let assert Ok(input) = simplifile.read("input_2026/day01.txt")
  assert input |> day01_1.main == "84238448"
  assert input |> day01_2.main == "388672872"
}

pub fn day02_test() {
  let assert Ok(input) = simplifile.read("input_2026/day02.txt")
  assert input |> day02_1.main == "3368"
  assert input |> day02_2.main == "5629"
}

pub fn day03_test() {
  let assert Ok(input) = simplifile.read("input_2026/day03.txt")
  assert input |> day03_1.main == "380"
  assert input |> day03_2.main == "1980"
}

pub fn day04_test() {
  let assert Ok(input) = simplifile.read("input_2026/day04.txt")
  assert input |> day04_1.main == "8124"
  assert input |> day04_2.main == "1574"
}

pub fn day05_test() {
  let assert Ok(input) = simplifile.read("input_2026/day05.txt")
  assert input |> day05_1.main == "27797"
  assert input |> day05_2.main == "37974037"
}

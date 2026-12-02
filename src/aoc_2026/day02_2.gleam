import gleam/int
import gleam/list
import gleam/string

pub fn distance(from: Int, to: Int) -> Int {
  case from, to {
    _, _ if from == to -> 6
    _, _ if from < to -> to - from
    _, _ if from > to -> { to + 6 } - from

    _, _ -> panic
  }
}

pub fn main(input: String) -> String {
  input
  |> string.split(on: "")
  |> list.prepend("r")
  |> list.map(fn(char) {
    case char {
      "o" -> 1
      "y" -> 2
      "g" -> 3
      "b" -> 4
      "v" -> 5
      "r" -> 6
      _ -> panic
    }
  })
  |> list.sort(by: fn(a, b) { int.compare(b, a) })
  |> list.window_by_2
  |> list.map(fn(x) { distance(x.0, x.1) })
  |> int.sum
  |> int.to_string
}

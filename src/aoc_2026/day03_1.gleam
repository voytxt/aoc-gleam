import gleam/function
import gleam/int
import gleam/list
import gleam/string

type Pos {
  Pos(i: Int, j: Int)
}

fn parse(input: String) -> List(List(Pos)) {
  input
  |> string.split("\n")
  |> list.index_map(fn(line, i) {
    line
    |> string.to_graphemes
    |> list.index_map(fn(ch, j) {
      case ch {
        "." -> Error(Nil)
        "#" -> Ok(Pos(i:, j:))
        _ -> panic
      }
    })
    |> list.filter_map(function.identity)
  })
}

// a...b
// .   .
// .   .
// .   .
// c...d
fn does_form_a_square(a: Pos, b: Pos, positions: List(Pos)) -> Bool {
  assert a.i == b.i

  let side_length = b.j - a.j
  assert side_length > 0

  let c = Pos(..a, i: a.i + side_length)
  let d = Pos(..b, i: b.i + side_length)

  positions |> list.contains(c) && positions |> list.contains(d)
}

pub fn main(input: String) -> String {
  let lines = input |> parse
  let positions = lines |> list.flatten

  lines
  |> list.fold(from: 0, with: fn(acc: Int, line: List(Pos)) {
    line
    |> list.combination_pairs
    |> list.count(fn(sq) { does_form_a_square(sq.0, sq.1, positions) })
    |> int.add(acc)
  })
  |> int.to_string
}

import gleam/function
import gleam/int
import gleam/list
import gleam/set.{type Set}
import gleam/string
import u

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
fn does_form_a_square(a: Pos, b: Pos, positions: Set(Pos)) -> Bool {
  let vec_ab_i = b.i - a.i
  let vec_ab_j = b.j - a.j

  let c = Pos(i: a.i + vec_ab_j, j: a.j - vec_ab_i)
  let d = Pos(i: c.i + vec_ab_i, j: c.j + vec_ab_j)

  positions |> set.contains(c) && positions |> set.contains(d)
}

pub fn main(input: String) -> String {
  let positions = input |> parse |> list.flatten
  let positions_set = positions |> set.from_list

  positions
  |> list.combination_pairs
  |> list.count(fn(sq) { does_form_a_square(sq.0, sq.1, positions_set) })
  |> int.divide(by: 2)
  |> u.ok
  |> int.to_string
}

import gleam/int
import gleam/list
import gleam/pair
import gleam/string
import u

pub fn main(input: String) -> String {
  let lines = input |> string.split(on: "\n")

  lines
  |> list.unique
  |> list.map(fn(str) {
    #(str |> u.int, lines |> list.count(where: fn(x) { x == str }))
  })
  |> list.sort(by: fn(a, b) { int.compare(b.1, a.1) })
  |> list.take(3)
  |> list.map(with: pair.first)
  |> int.product
  |> int.to_string
}

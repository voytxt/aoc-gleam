import gleam/int
import gleam/list
import gleam/set.{type Set}
import gleam/string
import u

type Button {
  Num(Int)
  Multiply(by: Int)
  Divide(by: Int)
  Replace(each: String, with: String)
  ToOctal
  Backspace
}

pub fn main(input: String) -> String {
  let buttons: List(Button) =
    input
    |> string.split(" ")
    |> list.map(fn(button: String) {
      button
      |> string.slice(at_index: 1, length: string.length(button) - 2)
      |> string.to_graphemes
      |> fn(label: List(String)) {
        case label {
          [num] -> Num(num |> u.int)
          ["*", num] -> Multiply(by: num |> u.int)
          ["/", num] -> Divide(by: num |> u.int)
          [each, "-", ">", with] -> Replace(each:, with:)
          ["o", "c", "t"] -> ToOctal
          ["b", "k", "s", "p"] -> Backspace

          _ -> panic
        }
      }
    })

  buttons
  |> list.filter_map(fn(button) {
    case button {
      Num(num) -> Ok(num)
      Replace(each: "0", with: num) -> Ok(num |> u.int)
      _ -> Error(Nil)
    }
  })
  |> list.fold(from: set.new(), with: fn(seen, num) {
    list.fold(buttons, from: seen, with: fn(seen, button) {
      loop(seen:, num:, button:, buttons:)
    })
  })
  |> set.to_list
  |> int.sum
  |> int.to_string
}

fn loop(
  seen seen: Set(Int),
  num num: Int,
  button button: Button,
  buttons buttons: List(Button),
) -> Set(Int) {
  let seen = seen |> set.insert(num)
  let num = num |> apply_button(button)

  case num > 9999 || seen |> set.contains(num) {
    True -> seen

    False ->
      list.fold(over: buttons, from: seen, with: fn(seen, button) {
        loop(seen:, num:, button:, buttons:)
      })
  }
}

fn apply_button(acc: Int, button: Button) {
  case button {
    Num(num) -> acc * 10 + num
    Multiply(by:) -> acc * by
    Divide(by:) -> acc / by
    Replace(each:, with:) ->
      acc
      |> int.to_string
      |> string.replace(each:, with:)
      |> u.int
    ToOctal -> acc |> int.to_base8 |> u.int
    Backspace -> acc / 10
  }
}

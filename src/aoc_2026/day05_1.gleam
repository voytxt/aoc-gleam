import gleam/int
import gleam/list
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
    |> list.map(fn(button) {
      button
      |> string.slice(at_index: 1, length: string.length(button) - 2)
      |> string.to_graphemes
      |> fn(label) {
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
  |> list.flat_map(fn(num) {
    list.flat_map(buttons, fn(second_button) {
      let num2 = num |> apply_button(second_button)

      [num2, ..list.map(buttons, apply_button(num2, _))]
    })
    |> list.prepend(num)
  })
  |> list.unique
  |> int.sum
  |> int.to_string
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

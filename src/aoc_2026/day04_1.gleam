import gleam/bool
import gleam/dict
import gleam/int
import gleam/list
import gleam/option.{type Option, None, Some}
import gleam/string

pub fn main(input: String) -> String {
  input
  |> string.split("\n")
  |> list.fold(from: 0, with: fn(acc, line) {
    let chars = line |> string.to_graphemes

    chars
    |> list.map(fn(char) {
      case char {
        "?" -> None
        color -> Some(color)
      }
    })
    |> min_instruction_count(count: 1, length: chars |> list.length)
    |> int.add(acc)
  })
  |> int.to_string
}

fn min_instruction_count(
  colors: List(Option(a)),
  count count: Int,
  length length: Int,
) -> Int {
  use <- bool.guard(when: count > length, return: length)

  colors
  |> list.index_fold(from: dict.new(), with: fn(dict, color, index) {
    case color {
      Some(color) -> {
        dict.upsert(in: dict, update: index % count, with: fn(color_list) {
          case color_list {
            Some(color_list) -> [color, ..color_list]
            None -> [color]
          }
        })
      }

      None -> dict
    }
  })
  |> dict.values
  |> list.all(fn(colors) { colors |> list.unique |> list.length == 1 })
  |> fn(is_correct) {
    case is_correct {
      True -> count
      False -> colors |> min_instruction_count(count: count + 1, length:)
    }
  }
}

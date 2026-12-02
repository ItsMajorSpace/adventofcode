defmodule AocItsMajorSpace.Solutions.Y26.Day02 do
  alias AoC.Input

  def parse(input, _part) do
    Input.read!(input)
    |> String.trim()
    |> String.graphemes()
  end

  def next(_cur_col, [], _acc), do: 0

  def next(cur_col, [head_col | tail], acc) do
    graphemes = "roygbv" |> String.graphemes()
    idx_cur = graphemes |> Enum.find_index(fn c -> c == cur_col end)

    idx_next =
      graphemes
      |> Enum.find_index(fn c -> c == head_col end)

    step_size = if idx_cur >= idx_next, do: 6 - idx_cur + idx_next, else: idx_next - idx_cur
    next(head_col, tail, acc) + step_size
  end

  def part_one(problem) do
    next("r", problem, 0)
  end

  # def part_two(problem) do
  #   problem
  # end
end

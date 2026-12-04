defmodule AocItsMajorSpace.Solutions.Y26.Day02 do
  alias AoC.Input

  def parse(input, _part) do
    Input.read!(input)
    |> String.trim()
    |> String.graphemes()
  end

  def distance(idx_cur, idx_next),
    do:
      if(idx_cur >= idx_next,
        do: 6 - idx_cur + idx_next,
        else: idx_next - idx_cur
      )

  def idx_of(char) do
    "roygbv" |> String.graphemes() |> Enum.find_index(fn c -> c == char end)
  end

  def next(_, [], _), do: 0

  def next(cur_col, [head_col | tail], acc) do
    next(head_col, tail, acc) + distance(idx_of(cur_col), idx_of(head_col))
  end

  def part_one(problem) do
    next("r", problem, 0)
  end

  def part_two(problem) do
    cur = "r"

    next(cur, problem |> Enum.sort_by(fn c -> distance(idx_of(cur), idx_of(c)) end, :desc), 0)
  end
end

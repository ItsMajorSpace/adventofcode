defmodule AocItsMajorSpace.Solutions.Y26.Day01 do
  alias AoC.Input

  def parse(input, _part) do
    Input.read!(input)
    |> String.split("\n", trim: true)
    |> Enum.map(&String.to_integer/1)
  end

  def prod_by_top_x(problem, dir) do
    problem
    |> Enum.frequencies()
    |> Enum.sort_by(fn {_, v} -> v end, dir)
    |> Enum.take(3)
    |> Enum.product_by(fn {k, _} -> k end)
  end

  def part_one(problem) do
    problem |> prod_by_top_x(:desc)
  end

  def part_two(problem) do
    problem |> prod_by_top_x(:asc)
  end
end

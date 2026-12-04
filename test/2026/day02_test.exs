defmodule AocItsMajorSpace.Solutions.Y26.Day02Test do
  alias AoC.Input, warn: false
  alias AocItsMajorSpace.Solutions.Y26.Day02, as: Solution, warn: false
  use ExUnit.Case, async: true

  # To run the test, run one of the following commands:
  #
  #     mix AoC.test --year 2026 --day 2
  #
  #     mix test test/2026/day02_test.exs
  #
  # To run the solution
  #
  #     mix AoC.run --year 2026 --day 2 --part 1
  #
  # Use sample input file:
  #
  #     # returns {:ok, "priv/input/2026/day-02-mysuffix.inp"}
  #     {:ok, path} = Input.resolve(2026, 2, "mysuffix")
  #
  # Good luck!

  defp solve(input, part) do
    problem =
      input
      |> Input.as_file()
      |> Solution.parse(part)

    apply(Solution, part, [problem])
  end

  test "part one example" do
    inputs = [
      {"obbvb", 16},
      {"roygbv", 11},
      {"vbgyor", 30},
      {"vvvvvv", 35}
    ]

    for x <- inputs do
      {input, res} = x
      assert res == solve(input, :part_one)
    end
  end

  # Once your part one was successfully sumbitted, you may uncomment this test
  # to ensure your implementation was not altered when you implement part two.

  @part_one_solution 3457
  #
  test "part one solution" do
    assert {:ok, @part_one_solution} == AoC.run(2026, 2, :part_one)
  end

  test "part two example" do
    inputs = [
      # {"rybryb", 32},          
      {"vrvbvg", 33},
      {"groovyyoyo", 55},
      {"roygbvroygbvroygbv", 103}
    ]

    for x <- inputs do
      {input, res} = x
      assert res == solve(input, :part_two)
    end
  end

  # You may also implement a test to validate the part two to ensure that you
  # did not broke your shared modules when implementing another problem.

  @part_two_solution CHANGE_ME

  test "part two solution" do
    IO.inspect(AoC.run(2026, 2, :part_two), label: "part_two")
    assert {:ok, @part_two_solution} == AoC.run(2026, 2, :part_two)
  end
end

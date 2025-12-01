defmodule AdventOfCode.Day01Test do
  use ExUnit.Case

  import AdventOfCode.Day01

  test "part1" do
    input =
      ~S"""
        L68
        L30
        R48
        L5
        R60
        L55
        L1
        L99
        R14
        L82
      """

    result = part1(input)

    assert result == 3
  end

  test "part2" do
    input =
      ~S"""
        L68
        L30
        R48
        L5
        R60
        L55
        L1
        L99
        R14
        L82
      """

    result = part2(input)

    assert result == 6
  end

  test "part2 b" do
    input =
      ~S"""
        R1000
        L50
      """

    result = part2(input)

    assert result == 11
  end

  test "part 2 c" do
    # r41 -> 1
    # r46 -> 2 # 20
    # l33 -> 3 - 31
    # r38 -> 4 26
    # l32 -> 5 - 6
    # r39 -> 7 - 33
    input =
      ~S"""
      R46
      L12
      R1
      R12
      R41
      R10
      L45
      R32
      R6
      R31
      R46
      L18
      L33
      R19
      R38
      L32
      R39
      L14
      L33
      """

    result = part2(input)

    assert result == 7
  end
end

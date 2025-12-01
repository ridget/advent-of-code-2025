defmodule AdventOfCode.Day01 do
  @range 0..99
  @range_size Range.size(@range)

  def part1(input_string) do
    {final_zero_count, _final_position} =
      String.split(input_string, "\n", trim: true, include_blanks: false)
      |> Enum.map(&String.trim/1)
      |> Enum.reduce({0, 50}, fn instruction, {zero_count, current_position} ->
        <<direction::binary-size(1), clicks::binary>> = instruction
        clicks = String.to_integer(clicks)

        next_position =
          case direction do
            "L" -> turn_left(current_position, clicks)
            "R" -> turn_right(current_position, clicks)
          end

        new_zero_count =
          if next_position == 0 do
            zero_count + 1
          else
            zero_count
          end

        {new_zero_count, next_position}
      end)

    final_zero_count
  end

  def turn_left(current_position, clicks) do
    Integer.mod(current_position - clicks, @range_size)
  end

  def turn_right(current_position, clicks) do
    Integer.mod(current_position + clicks, @range_size)
  end

  def part2(input_string) do
    initial_state = {50, 0}

    {_final_position, final_zero_count} =
      input_string
      |> String.split("\n", trim: true, include_blanks: false)
      |> Enum.map(&String.trim/1)
      |> Enum.reduce(initial_state, fn instruction, {current_position, zero_count} ->
        <<direction::binary-size(1), clicks::binary>> = instruction
        clicks = String.to_integer(clicks)

        case direction do
          "L" -> turn_left_2(current_position, clicks, zero_count)
          "R" -> turn_right_2(current_position, clicks, zero_count)
        end
      end)

    final_zero_count
  end

  defp turn_left_2(current_position, clicks, zero_count) do
    partial_clicks = rem(clicks, @range_size)

    crossing_count =
      if current_position - partial_clicks <= 0 and current_position != 0 do
        1
      else
        0
      end

    full_rotations = div(clicks, @range_size)

    new_landings = crossing_count + full_rotations

    next_position = Integer.mod(current_position - clicks, @range_size)

    {next_position, zero_count + new_landings}
  end

  defp turn_right_2(current_position, clicks, zero_count) do
    new_landings = div(current_position + clicks, @range_size)

    next_position = Integer.mod(current_position + clicks, @range_size)

    {next_position, zero_count + new_landings}
  end
end

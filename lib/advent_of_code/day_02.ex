defmodule AdventOfCode.Day02 do
  def part1(input_list) do
    list_of_ranges =
      input_list
      |> String.split(",", trim: true)
      |> Enum.map(fn range_str ->
        cleaned_range_str = String.trim(range_str)

        [start_str, end_str] = String.split(cleaned_range_str, "-")

        start_int = String.to_integer(start_str)
        end_int = String.to_integer(end_str)
        start_int..end_int
      end)

    list_of_ranges
    |> Enum.flat_map(fn number_range ->
      Enum.filter(number_range, fn number ->
        is_a_repeated_sequence?(number)
      end)
    end)
    |> Enum.sum()
  end

  def part2(input_list) do
    list_of_ranges =
      input_list
      |> String.split(",", trim: true)
      |> Enum.map(fn range_str ->
        cleaned_range_str = String.trim(range_str)

        [start_str, end_str] = String.split(cleaned_range_str, "-")

        start_int = String.to_integer(start_str)
        end_int = String.to_integer(end_str)

        if start_int <= end_int do
          start_int..end_int
        else
          nil
        end
      end)
      |> Enum.reject(&(&1 == nil))

    list_of_ranges
    |> Enum.flat_map(fn number_range ->
      Enum.filter(number_range, fn number ->
        is_a_repeated_sequence_2?(number)
      end)
    end)
    |> Enum.sum()
  end

  defp is_a_repeated_sequence?(number) do
    digits = Integer.digits(number)
    len = digits |> length

    if rem(len, 2) != 0 do
      false
    else
      half_len = div(len, 2)
      first_half = Enum.slice(digits, 0, half_len)
      second_half = Enum.slice(digits, half_len, half_len)

      first_half == second_half
    end
  end

  defp is_a_repeated_sequence_2?(number) when number < 10, do: false

  defp is_a_repeated_sequence_2?(number) do
    s = Integer.to_string(number)
    len = String.length(s)

    if len < 2, do: false

    1..div(len, 2)
    |> Enum.any?(fn prefix_len ->
      if rem(len, prefix_len) == 0 do
        prefix = String.slice(s, 0, prefix_len)

        repeat_count = div(len, prefix_len)

        String.duplicate(prefix, repeat_count) == s
      else
        false
      end
    end)
  end
end

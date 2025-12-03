defmodule AdventOfCode.Day03 do
  @keep_count 12
  # is this number the highest and is there any other numbers in the list
  # is this number the second highest

  def battery_digits([], current_highest, second_highest) do
    {current_highest, second_highest}
  end

  def battery_digits([last_value], current_highest, nil) do
    {current_highest, last_value}
  end

  def battery_digits([last_value], current_highest, second_highest) do
    cond do
      last_value > second_highest ->
        {current_highest, last_value}

      true ->
        {current_highest, second_highest}
    end
  end

  def battery_digits([head | tail], nil, nil) do
    battery_digits(tail, head, nil)
  end

  def battery_digits([head | tail], current_highest, nil) do
    cond do
      head > current_highest ->
        battery_digits(tail, head, nil)

      true ->
        battery_digits(tail, current_highest, head)
    end
  end

  def battery_digits([head | tail], current_highest, second_highest) do
    cond do
      head > current_highest ->
        battery_digits(tail, head, nil)

      head > second_highest ->
        battery_digits(tail, current_highest, head)

      true ->
        battery_digits(tail, current_highest, second_highest)
    end
  end

  def part1(input_string) do
    input_string
    |> String.split("\n", trim: true)
    |> Enum.map(&String.graphemes/1)
    |> Enum.map(fn digits ->
      {top, bottom} =
        Enum.map(digits, &String.to_integer/1)
        |> battery_digits(nil, nil)

      "#{top}#{bottom}"
      |> String.to_integer()
    end)
    |> Enum.sum()
  end

  def largest_sequence(digits) do
    rem_digits = Enum.count(digits) - @keep_count

    {final_digits, _deletions_left} =
      Enum.reduce(digits, {[], rem_digits}, fn current_digit, {stack, rem_digits_left} ->
        {new_stack, new_rem_digits_left} =
          do_greedy_pop(stack, rem_digits_left, current_digit)

        {[current_digit | new_stack], new_rem_digits_left}
      end)

    final_digits
    |> Enum.reverse()
    |> Enum.take(@keep_count)
    |> Enum.join()
    |> String.to_integer()
  end

  defp do_greedy_pop([last_digit | rest], k_left, current_digit)
       when k_left > 0 and current_digit > last_digit do
    do_greedy_pop(rest, k_left - 1, current_digit)
  end

  defp do_greedy_pop(stack, k_left, _current_digit), do: {stack, k_left}

  def part2(input_string) do
    input_string
    |> String.split("\n", trim: true)
    |> Enum.map(fn line ->
      digits =
        line
        |> String.graphemes()
        |> Enum.map(&String.to_integer/1)

      largest_sequence(digits)
    end)
    |> Enum.sum()
  end
end

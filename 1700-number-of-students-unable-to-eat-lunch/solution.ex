defmodule Solution do
  @spec count_students(students :: [integer], sandwiches :: [integer]) :: integer
  def count_students(students, sandwiches) do
    ones = length(Enum.filter(students, fn x -> x == 1 end))
    zeros = length(Enum.filter(students, fn x -> x == 0 end))

    solve(sandwiches, ones, zeros)
  end

  defp solve(rest, -1, _), do: length(rest) + 1
  defp solve(rest, _, -1), do: length(rest) + 1
  defp solve([1|t], ones, zeros), do: solve(t, ones-1, zeros)
  defp solve([0|t], ones, zeros), do: solve(t, ones, zeros-1)
  defp solve([], 0, 0), do: 0
end
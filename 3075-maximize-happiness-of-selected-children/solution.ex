defmodule Solution do
  @spec maximum_happiness_sum(happiness :: [integer], k :: integer) :: integer
  def maximum_happiness_sum(happiness, k) do
    happiness
    |> Enum.sort
    |> Enum.reverse
    |> Enum.slice(0..k-1)
    |> solve(0, 0)
  end

  defp solve([a|rest], answ, decrement) when a <= decrement, do: answ
  defp solve([], answ, _), do: answ
  defp solve([a|rest], answ, decrement), do: solve(rest, answ + max(a-decrement, 0), decrement+1)
end
defmodule Solution do
  @spec time_required_to_buy(tickets :: [integer], k :: integer) :: integer
  def time_required_to_buy(tickets, k) do
    size = Enum.at tickets, k
    solve(tickets, k, size)
  end

  defp solve([], _, _), do: 0
  defp solve([h|tail], 0, size), do: min(h, size) + solve(tail, -1, size-1)
  defp solve([h|tail], k, size), do: min(h, size) + solve(tail, k-1, size)
end
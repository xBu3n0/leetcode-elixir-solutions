defmodule Solution do
  @spec two_sum(nums :: [integer], target :: integer) :: [integer]
  def two_sum(nums, target) do
    solve(nums, 0, target, %{})
  end

  defp solve([], _, _, _), do: [-1, -1]
  defp solve([h|t], acc_index, target, map) do
    case Map.has_key?(map, target-h) do
        true ->
            [Map.get(map, target-h), acc_index]
        _ ->
            solve(t, acc_index+1, target, Map.put(map, h, acc_index))
    end
  end
end
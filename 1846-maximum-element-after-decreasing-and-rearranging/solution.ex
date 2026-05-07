defmodule Solution do
  @spec maximum_element_after_decrementing_and_rearranging(arr :: [integer]) :: integer
  def maximum_element_after_decrementing_and_rearranging(arr) do
    arr
    |> Enum.sort()
    |> Enum.reduce(0, fn
      n, n -> n
      _, n -> n + 1
    end)
  end
end
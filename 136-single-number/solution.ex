defmodule Solution do
  @spec single_number(nums :: [integer]) :: integer
  def single_number(nums) do
    List.foldl nums, 0, fn x, acc -> Bitwise.bxor(x, acc) end
  end
end
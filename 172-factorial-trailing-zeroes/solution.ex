defmodule Solution do
  @spec trailing_zeroes(n :: integer) :: integer
  def trailing_zeroes(0), do: 0
  def trailing_zeroes(n) do
    next = Integer.floor_div(n, 5)
    next + trailing_zeroes(next)
  end
end
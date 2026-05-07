defmodule Solution do
  @spec divide(dividend :: integer, divisor :: integer) :: integer
  def divide(dividend, divisor) do
    signal = sign(dividend) * sign(divisor)

    value = trunc(signal) * Integer.floor_div(abs(dividend), abs(divisor))

    if value == 2147483648 do
        2147483647
    else
        value
    end
  end

  defp sign(a) when a < 0, do: -1
  defp sign(_), do: 1
end
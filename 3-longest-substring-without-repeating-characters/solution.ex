defmodule Solution do
  @spec length_of_longest_substring(s :: String.t) :: integer
  def length_of_longest_substring(s) do
    solve(s, MapSet.new(), [], 0)
  end

  defp while(set, c, [h|t]) when c != h, do: while(MapSet.delete(set, h), c, t)
  defp while(set, _, [_|new_stack]), do: [set, new_stack]

  defp solve(<<c::utf8, rest::binary>>, set, stack, answ) do
    if MapSet.member? set, c do
      [set, stack] = while(set, c, stack)

      stack = stack ++ [c]

      answ = max(length(stack), answ)
      solve(rest, set, stack, answ)
    else
      stack = stack ++ [c]
      set = MapSet.put set, c

      answ = max(length(stack), answ)
      solve(rest, set, stack, answ)
    end
  end

  defp solve(<<>>, _, _, answ), do: answ
end
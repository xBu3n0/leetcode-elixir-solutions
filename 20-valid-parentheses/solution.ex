defmodule Solution do
  @spec is_valid(s :: String.t) :: boolean
  def is_valid(s) do
    solve(s, [])
  end

  defp solve(<<"("::utf8, rest::binary>>, stack), do: solve(rest, ["(" | stack])
  defp solve(<<")"::utf8, rest::binary>>, ["(" | tail]), do: solve(rest, tail)

  defp solve(<<"["::utf8, rest::binary>>, stack), do: solve(rest, ["[" | stack])
  defp solve(<<"]"::utf8, rest::binary>>, ["[" | tail]), do: solve(rest, tail)

  defp solve(<<"{"::utf8, rest::binary>>, stack), do: solve(rest, ["{" | stack])
  defp solve(<<"}"::utf8, rest::binary>>, ["{" | tail]), do: solve(rest, tail)

  defp solve(<<>>, stack), do: length(stack) == 0
  defp solve(_, _), do: false
end
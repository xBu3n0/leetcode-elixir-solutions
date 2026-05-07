defmodule Solution do
  @spec longest_common_prefix(strs :: [String.t]) :: String.t
  def longest_common_prefix(strs) do
    [first | _] = strs
    List.foldl(strs, first, fn x, acc -> take(x, acc) end)
  end

  defp take(<<x::utf8, rest1::binary>>, <<x::utf8, rest2::binary>>), do: <<x>> <> take(rest1, rest2)
  defp take(_, _), do: <<>>
end
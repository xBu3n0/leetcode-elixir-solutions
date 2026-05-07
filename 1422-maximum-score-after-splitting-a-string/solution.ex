defmodule Solution do
    defp solve(<<_::8>>, _, answ), do: answ
    defp solve(<<"1", rest::binary>>, v, answ), do: solve(rest, v-1, answ)
    defp solve(<<"0", rest::binary>>, v, answ), do: solve(rest, v+1, max(answ, v+1))

    defp count_ones(<<"1", rest::binary>>), do: 1+count_ones(rest)
    defp count_ones(<<"0", rest::binary>>), do: count_ones(rest)
    defp count_ones(<<>>), do: 0

    @spec max_score(s :: String.t) :: integer
    def max_score(s) do
        <<top::8, rest::binary>> = s
        qtd = count_ones(rest)

        case <<top>> do
            "1" ->
                solve(rest, qtd, qtd)
            "0" ->
                solve(rest, qtd+1, qtd+1)
        end
    end
end
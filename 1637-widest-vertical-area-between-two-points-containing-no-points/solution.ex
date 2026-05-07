defmodule Solution do
    defp solve_p(answ, [x1, x2 | tail]), do: solve_p(max(answ, x2-x1), [x2 | tail])
    defp solve_p(answ, _), do: answ

    defp solve(list), do: solve_p(0, list)

    @spec max_width_of_vertical_area(points :: [[integer]]) :: integer
    def max_width_of_vertical_area(points) do
        points
        |> Enum.map(fn([x, _]) -> x end)
        |> Enum.sort
        |> solve
    end
end
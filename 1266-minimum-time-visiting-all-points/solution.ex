defmodule Solution do
    defp distance([x1, y1], [x2, y2]), do: max(abs(x2-x1), abs(y2-y1))

    defp walk(_, []), do: 0
    defp walk(old_point, [next_point | rest]), do:
        distance(old_point, next_point) + walk(next_point, rest)

    @spec min_time_to_visit_all_points(points :: [[integer]]) :: integer
    def min_time_to_visit_all_points([first_point | rest]), do: walk(first_point, rest)
end
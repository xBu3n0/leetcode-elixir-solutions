defmodule Solution do

    @spec reduction_operations(nums :: [integer]) :: integer
    def reduction_operations(nums) do
        list = Enum.sort(
            Map.to_list(
                List.foldl(nums, %{},
                    fn(v, map) ->
                        Map.update map, v, 1, &(&1 + 1)
                    end
                )
            )
        )

        List.foldl(list, {0, 0}, fn({_, f}, {result, mult}) ->
            {result + mult * f, mult + 1}
        end) |> elem 0
    end
end
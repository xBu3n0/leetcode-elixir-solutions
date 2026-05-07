defmodule Solution do
  defp visited(<<"N", rest::binary>>, {px, py}, map) do
    if Map.get(map, {px, py + 1}) != nil do
        true
    else
        visited(rest, {px, py + 1}, Map.put(map, {px, py + 1}, true))
    end
  end

  defp visited(<<"W", rest::binary>>, {px, py}, map) do
    if Map.get(map, {px - 1, py}) != nil do
        true
    else
        visited(rest, {px - 1, py}, Map.put(map, {px - 1, py}, true))
    end
  end

  defp visited(<<"E", rest::binary>>, {px, py}, map) do
    if Map.get(map, {px + 1, py}) != nil do
        true
    else
        visited(rest, {px + 1, py}, Map.put(map, {px + 1, py}, true))
    end
  end

  defp visited(<<"S", rest::binary>>, {px, py}, map) do
    if Map.get(map, {px, py - 1}) != nil do
        true
    else
        visited(rest, {px, py - 1}, Map.put(map, {px, py - 1}, true))
    end
  end

  defp visited(<<>>, _, _), do: false
  
  @spec is_path_crossing(path :: String.t) :: boolean
  def is_path_crossing(path) do
    visited(path, {0, 0}, %{{0, 0} => true})
  end
end
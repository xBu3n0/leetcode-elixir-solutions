defmodule Solution do
  @spec min_moves_to_seat(seats :: [integer], students :: [integer]) :: integer
  def min_moves_to_seat(seats, students) do
    seats = 
    seats
    |> Enum.sort
    
    students =
    students
    |> Enum.sort

    Enum.zip(seats, students)
    |> Enum.map(fn {x, y} -> abs(x-y) end)
    |> Enum.sum
  end
end
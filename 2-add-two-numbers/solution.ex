# Definition for singly-linked list.
#
# defmodule ListNode do
#   @type t :: %__MODULE__{
#           val: integer,
#           next: ListNode.t() | nil
#         }
#   defstruct val: 0, next: nil
# end

defmodule Solution do
  @spec add_two_numbers(l1 :: ListNode.t | nil, l2 :: ListNode.t | nil) :: ListNode.t | nil
  def add_two_numbers(l1, l2) do
    add(l1, l2, 0)
  end

  defp add(nil, nil, 0), do: nil
  defp add(nil, nil, 1), do: %ListNode{val: 1, next: nil}
  defp add(l1, nil, add_one), do: %ListNode{val: Integer.mod((l1.val + add_one), 10), next: add(l1.next, nil, Integer.floor_div((l1.val + add_one), 10))}
  defp add(nil, l2, add_one), do: add(l2, nil, add_one)
  defp add(l1, l2, add_one), do: %ListNode{val: Integer.mod((l1.val + l2.val + add_one), 10), next: add(l1.next, l2.next, Integer.floor_div((l1.val + l2.val + add_one), 10))}
  
end
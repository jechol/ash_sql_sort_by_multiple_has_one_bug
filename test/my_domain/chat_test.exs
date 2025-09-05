defmodule MyDomain.ChatTest do
  use AiPersonalChef.DataCase

  alias MyDomain.Chat
  import Ash.Expr

  test "Sort chat by single calculation - case 1" do
    Chat
    |> Ash.Query.for_read(:read)
    |> Ash.Query.sort([
      {calc(expr(last_unread_message.sent_at)), :desc}
    ])
    |> Ash.read!()
  end

  test "Sort chat by single calculation - case 2" do
    Chat
    |> Ash.Query.for_read(:read)
    |> Ash.Query.sort([
      {calc(expr(last_message.read_at)), :desc}
    ])
    |> Ash.read!()
  end

  test "Sort chat by both calculations" do
    Chat
    |> Ash.Query.for_read(:read)
    |> Ash.Query.sort([
      {calc(expr(last_unread_message.sent_at)), :desc},
      {calc(expr(last_message.read_at)), :desc}
    ])
    |> Ash.read!()
  end
end

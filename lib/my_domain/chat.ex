defmodule MyDomain.Chat do
  use Ash.Resource,
    otp_app: :ai_personal_chef,
    domain: MyDomain,
    data_layer: AshPostgres.DataLayer

  require Ash.Sort

  postgres do
    table "chats"
    repo AiPersonalChef.Repo
  end

  actions do
    defaults [:read]

    create :create do
      accept :*
    end
  end

  attributes do
    uuid_primary_key :id
  end

  relationships do
    has_one :last_message, MyDomain.Message do
      public? true
      from_many? true
      sort sent_at: :desc
    end

    has_one :last_unread_message, MyDomain.Message do
      public? true
      from_many? true
      filter expr(is_nil(read_at))
      sort sent_at: :desc
    end
  end

  # calculations do
  #   calculate :last_message_sent_at, :utc_datetime, expr(last_message.sent_at)
  #   calculate :last_unread_message_sent_at, :utc_datetime, expr(last_unread_message.sent_at)
  # end
end

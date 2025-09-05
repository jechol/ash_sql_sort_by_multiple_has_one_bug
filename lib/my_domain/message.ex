defmodule MyDomain.Message do
  use Ash.Resource,
    otp_app: :ai_personal_chef,
    domain: MyDomain,
    data_layer: AshPostgres.DataLayer

  require Ash.Sort

  postgres do
    table "messages"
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
    attribute :sent_at, :utc_datetime, default: &DateTime.utc_now/0, public?: true
    attribute :read_at, :utc_datetime, public?: true
  end

  relationships do
    belongs_to :chat, MyDomain.Chat, allow_nil?: false, public?: true
  end
end

defmodule MyDomain do
  use Ash.Domain,
    otp_app: :ai_personal_chef

  resources do
    resource MyDomain.Chat
    resource MyDomain.Message
  end
end

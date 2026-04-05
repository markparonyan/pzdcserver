defmodule Pzdcserver.Repo do
  use Ecto.Repo,
    otp_app: :pzdcserver,
    adapter: Ecto.Adapters.SQLite3
end

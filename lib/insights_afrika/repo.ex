defmodule InsightsAfrika.Repo do
  use Ecto.Repo,
    otp_app: :insights_afrika,
    adapter: Ecto.Adapters.Postgres
end

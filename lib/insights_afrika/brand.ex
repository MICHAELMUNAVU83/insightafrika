defmodule InsightsAfrika.Brand do
  @moduledoc """
  Central access to public product identity.

  Keeping brand copy out of views and mailers makes the public rebrand
  independent from the stable OTP application and Elixir module names.
  """

  @default_brand [
    name: "Insights Afrika Lab",
    short_name: "Insights Afrika",
    tagline: "Evidence, Learning & Impact",
    support_email: "hello@insightsafrika.com",
    website_url: "https://insightsafrika.com",
    certificate_issuer: "Insights Afrika Lab"
  ]

  def get(key), do: config() |> Keyword.fetch!(key)
  def name, do: get(:name)
  def short_name, do: get(:short_name)
  def tagline, do: get(:tagline)
  def support_email, do: get(:support_email)
  def website_url, do: get(:website_url)
  def certificate_issuer, do: get(:certificate_issuer)

  defp config do
    Keyword.merge(@default_brand, Application.get_env(:insights_afrika, :brand, []))
  end
end

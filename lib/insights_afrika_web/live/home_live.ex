defmodule InsightsAfrikaWeb.HomeLive do
  use InsightsAfrikaWeb, :live_view

  import InsightsAfrikaWeb.InsightsHomeComponents
  alias InsightsAfrika.Accounts
  alias InsightsAfrika.Catalog

  @impl true
  def mount(_params, session, socket) do
    {:ok,
     socket
     |> assign(:page_title, "Insights Afrika Lab")
     |> assign(:page_title_suffix, "")
     |> assign(
       :meta_description,
       "Global South-led monitoring, evaluation and learning for evidence-based decisions and measurable social impact."
     )
     |> assign(:meta_robots, "index, follow")
     |> assign(:canonical_url, url(~p"/"))
     |> assign(:current_user, current_user(session))
     |> assign(:courses, Catalog.list_published_courses())}
  end

  @impl true
  def render(assigns) do
    ~H"""
    <div class="insights-home min-h-screen bg-white text-[#1f1f1f]">
      <.site_header current_user={@current_user} />
      <main>
        <.hero />
        <.partners />
        <.about />
        <.services />
        <.courses courses={@courses} />
        <.approach />
        <.team />
        <.call_to_action />
      </main>
      <.site_footer />
    </div>
    """
  end

  defp current_user(%{"user_token" => user_token}) do
    Accounts.get_user_by_session_token(user_token)
  end

  defp current_user(_session), do: nil
end

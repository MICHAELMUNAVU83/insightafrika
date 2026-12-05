defmodule InsightsAfrikaWeb.ReferralController do
  use InsightsAfrikaWeb, :controller

  # The `:referral_capture` plug on the :browser pipeline has already stored
  # `?ref=`; a signed-in user just goes to their dashboard, everyone else to
  # registration.
  def join(conn, _params) do
    case conn.assigns[:current_user] do
      %InsightsAfrika.Accounts.User{} = user ->
        redirect(conn, to: InsightsAfrikaWeb.UserAuth.signed_in_path(user))

      _ ->
        redirect(conn, to: ~p"/users/register")
    end
  end
end

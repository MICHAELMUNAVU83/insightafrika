defmodule InsightsAfrikaWeb.PageControllerTest do
  use InsightsAfrikaWeb.ConnCase

  test "GET /", %{conn: conn} do
    conn = get(conn, ~p"/")
    assert html_response(conn, 200) =~ "Insights Afrika Lab"
  end
end

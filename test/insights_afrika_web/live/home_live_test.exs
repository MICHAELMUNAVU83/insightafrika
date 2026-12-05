defmodule InsightsAfrikaWeb.HomeLiveTest do
  use InsightsAfrikaWeb.ConnCase

  import Phoenix.LiveViewTest
  import InsightsAfrika.AccountsFixtures
  import InsightsAfrika.CatalogFixtures
  alias InsightsAfrika.Accounts

  test "renders published backend courses on the homepage", %{conn: conn} do
    published = course_fixture(status: :published, title: "Backend Course")
    _draft = course_fixture(status: :draft, title: "Hidden Draft")
    _internal = course_fixture(status: :published, title: "Hidden Internal", is_internal: true)

    {:ok, _view, html} = live(conn, ~p"/")

    assert html =~ published.title
    refute html =~ "Hidden Draft"
    refute html =~ "Hidden Internal"
  end

  test "shows a learner dashboard button for logged-in learners", %{conn: conn} do
    conn = log_in_user(conn, user_fixture())

    {:ok, _view, html} = live(conn, ~p"/")

    assert html =~ "My dashboard"
    assert html =~ ~s|href="/dashboard"|
  end

  test "shows an admin dashboard button for logged-in administrators", %{conn: conn} do
    {:ok, admin} = user_fixture() |> Accounts.update_user_role(:admin)
    conn = log_in_user(conn, admin)

    {:ok, _view, html} = live(conn, ~p"/")

    assert html =~ "Admin dashboard"
    assert html =~ ~s|href="/admin"|
  end

  test "renders Insights Afrika's core public sections", %{conn: conn} do
    {:ok, _view, html} = live(conn, ~p"/")

    assert html =~ "Evidence, Learning"
    assert html =~ "Comprehensive MEL services"
    assert html =~ "Insights Afrika Academy"
    assert html =~ ~s|href="/courses"|
  end
end

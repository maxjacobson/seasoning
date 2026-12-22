require "application_system_test_case"

class OffSiteRedirectsTest < ApplicationSystemTestCase
  setup do
    @human = Human.create!(handle: "gordon", email: "gordon@example.com")

    @show = Show.create!(
      title: "Halt and Catch Fire",
      tmdb_tv_id: 59_659,
      slug: "halt-and-catch-fire",
      tmdb_last_refreshed_at: 1.day.ago,
      tmdb_next_refresh_at: 1.day.from_now
    )

    @season = Season.create!(
      show: @show,
      name: "Season 1",
      season_number: 1,
      episode_count: 1,
      tmdb_id: 62_139,
      slug: "season-1"
    )

    MyShow.create!(human: @human, show: @show, status: "currently_watching")
  end

  test "going back after an action stays on this site even when the browser claims to have come from another one" do
    visit redeem_magic_link_path(MagicLink.create!(email: @human.email).token)
    visit season_path(@show.slug, @season.slug)

    page.driver.with_playwright_page do |playwright_page|
      playwright_page.set_extra_http_headers({ "Referer" => "https://elsewhere.example/phishing" })
    end

    check "skipped"

    assert_content "Season 1 marked as skipped"
    assert_current_path season_path(@show.slug, @season.slug)
  end
end

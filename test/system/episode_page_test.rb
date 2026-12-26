require "application_system_test_case"

# System test covering the episode page display
class EpisodePageTest < ApplicationSystemTestCase
  setup do
    @human = Human.create!(handle: "donna", email: "donna@example.com", default_review_visibility: "anybody")
    @magic_link = MagicLink.create!(email: @human.email)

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
      episode_count: 10,
      tmdb_id: 62_139,
      slug: "season-1"
    )
    @episode = Episode.create!(
      season: @season,
      name: "I/O",
      episode_number: 1,
      tmdb_id: 976_455,
      air_date: Date.new(2014, 6, 1),
      still_path: "/6lWCAwVqOXdTB7ay5MIjff0rGpB.jpg"
    )

    @my_show = MyShow.create!(human: @human, show: @show, status: "currently_watching")
  end

  test "marking episode as seen on the episode page" do
    MySeason.create!(human: @human, season: @season)

    visit redeem_magic_link_path(@magic_link.token)
    click_on "Halt and Catch Fire"
    click_on "Season 1"
    click_on "I/O"

    assert_content "An episode of Halt and Catch Fire"

    checkbox = first("input[type='checkbox'][name='watched']")

    assert_not_predicate checkbox, :checked?
    checkbox.click

    assert_selector "#seen_form_episode_#{@episode.id} input[name='_method'][value='delete']", visible: :all

    my_season = MySeason.find_by(human: @human, season: @season)

    assert_includes my_season.watched_episode_numbers, 1
    assert_current_path episode_path(@show.slug, @season.slug, @episode.episode_number)
  end

  test "visiting episode page shows episode information" do
    visit redeem_magic_link_path(@magic_link.token)
    click_on "Halt and Catch Fire"
    click_on "Season 1"
    click_on "I/O"

    assert_content "I/O"
    assert_content "An episode of Halt and Catch Fire"
    assert_content "Season 1"
    assert_content "06/01/2014"
    assert_content "More info"
    assert_content "FYI"
    assert_content "Data last refreshed"
    assert_content "Data will next be refreshed in"
    assert_content(/in (about )?\d+ (day|days|hour|hours)/)

    assert page.has_link?("Halt and Catch Fire", href: "/shows/halt-and-catch-fire")
    assert page.has_link?("Season 1", href: "/shows/halt-and-catch-fire/season-1")
    assert page.has_link?("More info", href: "https://www.themoviedb.org/tv/59659/season/1/episode/1")
  end

  test "visiting episode page with future air date shows grayed out date" do
    @episode.update!(air_date: Date.tomorrow)

    visit redeem_magic_link_path(@magic_link.token)
    click_on "Halt and Catch Fire"
    click_on "Season 1"
    click_on "I/O"

    assert_content "I/O"
    formatted_date = Date.tomorrow.strftime("%m/%d/%Y")

    assert_content formatted_date
  end

  test "visiting episode page with no air date shows dash" do
    @episode.update!(air_date: nil)

    visit redeem_magic_link_path(@magic_link.token)
    click_on "Halt and Catch Fire"
    click_on "Season 1"
    click_on "I/O"

    assert_content "I/O"
    assert_content "—"
  end

  test "visiting episode page with no still image works" do
    @episode.update!(still_path: nil)

    visit redeem_magic_link_path(@magic_link.token)
    click_on "Halt and Catch Fire"
    click_on "Season 1"
    click_on "I/O"

    assert_content "I/O"
    assert_content "An episode of Halt and Catch Fire"
  end
end

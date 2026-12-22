require "application_system_test_case"

class PrivateReviewsTest < ApplicationSystemTestCase
  NOT_FOUND = "The page you were looking for doesn't exist."

  setup do
    @author = Human.create!(handle: "donna", email: "donna@example.com")
    show = Show.create!(title: "Halt and Catch Fire", slug: "halt-and-catch-fire", tmdb_tv_id: 1)
    season = Season.create!(
      show: show,
      name: "Season 1",
      slug: "season-1",
      season_number: 1,
      tmdb_id: 1,
      episode_count: 10
    )

    SeasonReview.create!(author: @author, season: season, body: "For everyone", viewing: 1)
    SeasonReview.create!(
      author: @author,
      season: season,
      body: "Just for me",
      viewing: 2,
      visibility: "viewable_by_only_me"
    )
  end

  test "a visitor sees the same thing for a private review as for one that does not exist" do
    visit "/donna/shows/halt-and-catch-fire/season-1/2"

    assert_content NOT_FOUND
    assert_no_content "Just for me"

    visit "/donna/shows/halt-and-catch-fire/season-1/3"

    assert_content NOT_FOUND
  end

  test "a visitor can still read a public review" do
    visit "/donna/shows/halt-and-catch-fire/season-1"

    assert_content "For everyone"
  end

  test "the author can read their own private review" do
    sign_in_as_author

    visit "/donna/shows/halt-and-catch-fire/season-1/2"

    assert_content "Just for me"
  end

  test "a visitor's review count on a profile leaves out private reviews" do
    visit "/donna"

    assert_content "reviews (1)"
  end

  test "the author's review count on their own profile includes private reviews" do
    sign_in_as_author

    visit "/donna"

    assert_content "reviews (2)"
  end

  private

  def sign_in_as_author
    visit redeem_magic_link_path(MagicLink.create!(email: @author.email).token)

    assert_content "No shows yet"
  end
end

require "test_helper"

class PrivateReviewsTest < ActionDispatch::IntegrationTest
  PASSWORD = "halt-and-catch-fire-2024"

  setup do
    @author = Human.create!(
      handle: "donna",
      email: "donna@example.com",
      password: PASSWORD,
      password_confirmation: PASSWORD
    )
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

  test "a visitor gets the same response for a private review as for one that does not exist" do
    get "/donna/shows/halt-and-catch-fire/season-1/2"
    private_review_status = response.status

    get "/donna/shows/halt-and-catch-fire/season-1/3"

    assert_equal 404, response.status
    assert_equal 404, private_review_status
  end

  test "a visitor can still read a public review" do
    get "/donna/shows/halt-and-catch-fire/season-1"

    assert_response :ok
    assert_includes response.body, "For everyone"
  end

  test "the author can read their own private review" do
    sign_in_as_author

    get "/donna/shows/halt-and-catch-fire/season-1/2"

    assert_response :ok
    assert_includes response.body, "Just for me"
  end

  test "a visitor's review count on a profile leaves out private reviews" do
    get "/donna"

    assert_includes response.body, "reviews (1)"
  end

  test "the author's review count on their own profile includes private reviews" do
    sign_in_as_author

    get "/donna"

    assert_includes response.body, "reviews (2)"
  end

  private

  def sign_in_as_author
    get login_path
    submit_form :post, login_path, email: @author.email, password: PASSWORD
  end
end

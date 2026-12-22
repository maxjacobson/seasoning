require "application_system_test_case"

class SessionRotationTest < ApplicationSystemTestCase
  PASSWORD = "halt-and-catch-fire-2024"
  SESSION_COOKIE = "_seasoning_session"

  setup do
    @human = Human.create!(
      handle: "donna",
      email: "donna@example.com",
      password: PASSWORD,
      password_confirmation: PASSWORD
    )
  end

  test "signing in with a magic link issues a new session id" do
    visit login_path
    session_id_before = session_id

    visit redeem_magic_link_path(MagicLink.create!(email: @human.email).token)

    assert_content "No shows yet"
    assert_not_equal session_id_before, session_id
  end

  test "signing in with a password issues a new session id" do
    visit login_path
    session_id_before = session_id

    sign_in_with_password

    assert_not_equal session_id_before, session_id
  end

  test "signing up issues a new session id" do
    visit redeem_magic_link_path(MagicLink.create!(email: "gordon@example.com").token)
    session_id_before = session_id

    fill_in "Your handle", with: "gordon"
    click_on "Go"

    assert_content "No shows yet"
    assert_not_equal session_id_before, session_id
  end

  test "signing out issues a new session id and the old one stops working" do
    visit login_path
    sign_in_with_password
    signed_in_session_id = session_id

    accept_confirm do
      click_on "Log out"
    end

    assert_content "Signed out! Come back soon."
    assert_not_equal signed_in_session_id, session_id

    use_session_id(signed_in_session_id)
    visit shows_path

    assert_content "Please sign in to continue."
  end

  private

  def sign_in_with_password
    within "[data-test-id='password-section']" do
      fill_in "Email", with: @human.email
      fill_in "Password", with: PASSWORD
      click_on "Sign in"
    end

    assert_content "No shows yet"
  end

  def session_id
    cookie = page.driver.with_playwright_page do |playwright_page|
      playwright_page.context.cookies.find { |candidate| candidate["name"] == SESSION_COOKIE }
    end

    cookie.fetch("value").tap { |value| assert_predicate value, :present? }
  end

  def use_session_id(value)
    page.driver.with_playwright_page do |playwright_page|
      playwright_page.context.add_cookies([{ name: SESSION_COOKIE, value: value, url: page.current_url }])
    end
  end
end

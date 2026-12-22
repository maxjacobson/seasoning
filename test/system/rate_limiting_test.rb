require "application_system_test_case"

class RateLimitingTest < ApplicationSystemTestCase
  DONNAS_PASSWORD = "halt-and-catch-fire-2024"
  TOO_MANY = "Too many attempts. Please wait a few minutes and try again."

  setup do
    Human.create!(
      handle: "donna",
      email: "donna@example.com",
      password: DONNAS_PASSWORD,
      password_confirmation: DONNAS_PASSWORD
    )
  end

  test "password sign-in is blocked after ten attempts, even with the right password" do
    10.times do
      attempt_password_sign_in("wrong-password")

      assert_content "Invalid email or password"
    end

    attempt_password_sign_in(DONNAS_PASSWORD)

    assert_content TOO_MANY

    visit shows_path

    assert_content "Please sign in to continue."
  end

  test "password sign-in attempts are counted separately for each visitor" do
    visiting_from "203.0.113.1"

    10.times do
      attempt_password_sign_in("wrong-password")

      assert_content "Invalid email or password"
    end

    visiting_from "203.0.113.2"
    attempt_password_sign_in(DONNAS_PASSWORD)

    assert_content "No shows yet"
  end

  test "only three sign-in links can be requested for one email address" do
    3.times do |attempt|
      visiting_from "203.0.113.#{attempt}"
      request_sign_in_link(" Donna@Example.com")

      assert_content "Sent! Check your email."
    end

    visiting_from "203.0.113.9"
    request_sign_in_link("donna@example.com")

    assert_content TOO_MANY
    assert_equal 3, ActionMailer::Base.deliveries.count
  end

  test "one visitor can only request ten sign-in links" do
    10.times do |attempt|
      request_sign_in_link("someone#{attempt}@example.com")

      assert_content "Sent! Check your email."
    end

    request_sign_in_link("someone-else@example.com")

    assert_content TOO_MANY
    assert_equal 10, ActionMailer::Base.deliveries.count
  end

  test "only three sign-up links can be requested for one email address" do
    3.times do |attempt|
      visiting_from "203.0.113.#{attempt}"
      request_sign_up_link("gordon@example.com")

      assert_content "Sent! Check your email."
    end

    visiting_from "203.0.113.9"
    request_sign_up_link("gordon@example.com")

    assert_content TOO_MANY
    assert_equal 3, ActionMailer::Base.deliveries.count
  end

  test "one visitor can only request ten sign-up links" do
    10.times do |attempt|
      request_sign_up_link("someone#{attempt}@example.com")

      assert_content "Sent! Check your email."
    end

    request_sign_up_link("someone-else@example.com")

    assert_content TOO_MANY
    assert_equal 10, ActionMailer::Base.deliveries.count
  end

  private

  def visiting_from(ip_address)
    page.driver.with_playwright_page do |playwright_page|
      playwright_page.context.set_extra_http_headers({ "CF-Connecting-IP" => ip_address })
    end
  end

  def attempt_password_sign_in(password)
    visit login_path

    within "[data-test-id='password-section']" do
      fill_in "Email", with: "donna@example.com"
      fill_in "Password", with: password
      click_on "Sign in"
    end
  end

  def request_sign_in_link(email)
    visit login_path

    within "[data-test-id='magic-link-section']" do
      fill_in "Email", with: email
      click_on "Send magic link"
    end
  end

  def request_sign_up_link(email)
    visit signup_path

    within "[data-test-id='signup-form']" do
      fill_in "Email", with: email
      click_on "Send magic link"
    end
  end
end

require "test_helper"

Capybara.register_driver :my_playwright do |app|
  Capybara::Playwright::Driver.new(
    app,
    browser_type: ENV["PLAYWRIGHT_BROWSER"]&.to_sym || :chromium,
    headless: (false unless ENV["CI"] || ENV["HEADLESS"])
  )
end

Capybara.server = :puma, { Silent: true }
Capybara.default_max_wait_time = 5
Capybara.test_id = "data-test-id"

# Setup for system tests
class ApplicationSystemTestCase < ActionDispatch::SystemTestCase
  driven_by :my_playwright

  def setup
    super

    @content_security_policy_violations = []
    page.driver.with_playwright_page do |playwright_page|
      playwright_page.on(
        "console",
        lambda { |message|
          @content_security_policy_violations << message.text if message.text.include?("Content Security Policy")
        }
      )
    end
  end

  def teardown
    ActionMailer::Base.deliveries.clear

    assert_empty @content_security_policy_violations, "The browser blocked something the page tried to load or run"

    super
  end
end

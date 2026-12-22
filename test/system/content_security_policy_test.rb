require "application_system_test_case"

class ContentSecurityPolicyTest < ApplicationSystemTestCase
  test "a script planted in the page does not run" do
    visit login_path

    page.execute_script(<<~JAVASCRIPT)
      const script = document.createElement("script");
      script.textContent = "document.title = 'planted script ran'";
      document.body.appendChild(script);
    JAVASCRIPT

    assert_blocked "script-src"
    assert_no_title "planted script ran"
  end

  test "a planted button with its own inline script does nothing when clicked" do
    visit login_path

    page.execute_script(<<~JAVASCRIPT)
      document.body.insertAdjacentHTML(
        "beforeend",
        "<button onclick=\\"document.title = 'planted handler ran'\\">Planted button</button>"
      );
    JAVASCRIPT
    click_on "Planted button"

    assert_blocked "script-src"
    assert_no_title "planted handler ran"
  end

  test "an image from another site is not loaded" do
    visit login_path

    page.execute_script(<<~JAVASCRIPT)
      const image = document.createElement("img");
      image.src = "https://tracker.example/pixel.png";
      document.body.appendChild(image);
    JAVASCRIPT

    assert_blocked "img-src"
  end

  private

  def assert_blocked(directive)
    deadline = Process.clock_gettime(Process::CLOCK_MONOTONIC) + Capybara.default_max_wait_time
    reported = false

    until reported || Process.clock_gettime(Process::CLOCK_MONOTONIC) > deadline
      reported = @content_security_policy_violations.any? { |violation| violation.include?(directive) }
      sleep 0.05 unless reported
    end

    assert reported, "Expected the browser to block something under #{directive}"
    @content_security_policy_violations.clear
  end
end

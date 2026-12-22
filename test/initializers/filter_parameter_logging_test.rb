require "test_helper"

class FilterParameterLoggingTest < ActiveSupport::TestCase
  test "sign-in form values are kept out of the request log" do
    filter = ActiveSupport::ParameterFilter.new(Rails.application.config.filter_parameters)

    logged = filter.filter(
      "email" => "donna@example.com",
      "password" => "halt-and-catch-fire-2024",
      "magic_link" => { "email" => "gordon@example.com" },
      "q" => "halt and catch fire"
    )

    assert_equal "[FILTERED]", logged["email"]
    assert_equal "[FILTERED]", logged["password"]
    assert_equal "[FILTERED]", logged["magic_link"]["email"]
    assert_equal "halt and catch fire", logged["q"]
  end
end

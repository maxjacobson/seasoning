ENV["RAILS_ENV"] ||= "test"

if ENV["COVERAGE"]
  require "simplecov"
  SimpleCov.start "rails" do
    minimum_coverage 87
    coverage(:line) { minimum 0, per: :file }

    group "Services", "app/services"
  end
end

require_relative "../config/environment"
require "rails/test_help"
require "webmock/minitest"

WebMock.disable_net_connect!(allow_localhost: true)

module ActiveSupport
  # Global test setup/configuration
  class TestCase
    parallelize(workers: :number_of_processors)

    parallelize_setup do |worker|
      SimpleCov.at_fork.call(worker) if ENV["COVERAGE"]
    end

    # Setup all fixtures in test/fixtures/*.yml for all tests in alphabetical order.
    fixtures :all

    # Add more helper methods to be used by all tests here...
  end
end

module ActionDispatch
  # Helpers for tests that make requests without a browser
  class IntegrationTest
    def submit_form(method, path, headers: {}, **params)
      token = css_select("form[action='#{path}'] input[name='authenticity_token']").first["value"]

      public_send(method, path, params: params.merge(authenticity_token: token), headers: headers)
    end
  end
end

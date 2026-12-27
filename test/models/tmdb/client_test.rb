require "test_helper"

module TMDB
  # unit tests for tmdb client
  class ClientTest < ActiveSupport::TestCase
    setup do
      @client = TMDB::Client.new
    end

    test "#tv_details" do
      response = JSON.parse(Rails.root.join("test/webmock/tmdb/halt-and-catch-fire.json").read)
      response["popularity"] = 0

      request = stub_request(:get, "https://api.themoviedb.org/3/tv/59659?api_key=xxxx")
                .to_return(
                  status: 200,
                  body: response.to_json
                )

      details = @client.tv_details(59_659)

      assert_equal 0, details.popularity
      assert_equal ["US"], details.origin_country
      assert_request_requested request
    end

    test "limits how long it will wait for TMDB" do
      stub_request(:get, "https://api.themoviedb.org/3/configuration?api_key=xxxx")
        .to_return(status: 200, body: Rails.root.join("test/webmock/tmdb/configuration.json").read)

      connection_options = nil
      original_start = Net::HTTP.method(:start)
      recording_start = lambda do |*args, **options, &block|
        connection_options = options
        original_start.call(*args, **options, &block)
      end

      Net::HTTP.stub(:start, recording_start) { @client.api_configuration }

      assert_equal 5, connection_options[:open_timeout]
      assert_equal 10, connection_options[:read_timeout]
      assert_equal 10, connection_options[:write_timeout]
      assert connection_options[:use_ssl]
    end

    test "a request that times out raises instead of hanging" do
      stub_request(:get, "https://api.themoviedb.org/3/tv/59659?api_key=xxxx").to_timeout

      assert_raises(Net::OpenTimeout) { @client.tv_details(59_659) }
    end
  end
end

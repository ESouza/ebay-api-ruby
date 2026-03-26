# frozen_string_literal: true

require "bundler/setup"
require "ebay"
require "webmock/rspec"

RSpec.configure do |config|
  config.expect_with :rspec do |expectations|
    expectations.include_chain_clauses_in_custom_matcher_descriptions = true
  end

  config.mock_with :rspec do |mocks|
    mocks.verify_partial_doubles = true
  end

  config.shared_context_metadata_behavior = :apply_to_host_groups
  config.filter_run_when_matching :focus
  config.example_status_persistence_file_path = "spec/examples.txt"
  config.disable_monkey_patching!
  config.warnings = true

  if config.files_to_run.one?
    config.default_formatter = "doc"
  end

  config.order = :random
  Kernel.srand config.seed

  config.before(:each) do
    WebMock.disable_net_connect!
    Ebay.reset!
    Ebay.configure do |c|
      c.client_id = "test_client_id"
      c.client_secret = "test_client_secret"
    end
    # Set app_id directly to avoid deprecation warning noise in test output
    Ebay.configuration.instance_variable_set(:@app_id, "test_app_id")
  end

  config.after(:each) do
    WebMock.reset!
  end
end

def stub_oauth_token
  stub_request(:post, "https://api.ebay.com/identity/v1/oauth2/token")
    .to_return(
      status: 200,
      headers: { 'Content-Type' => 'application/json' },
      body: {
        access_token: "test_token",
        expires_in: 7200,
        token_type: "Application Access Token"
      }.to_json
    )
end

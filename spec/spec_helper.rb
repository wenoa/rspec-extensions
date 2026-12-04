require "simplecov"
require "simplecov-console"

if ENV["COVERAGE"]
  SimpleCov.start {
    enable_coverage :branch
  }
end

require "json"
require_relative "../lib/rspec_extensions"
require_relative "support/fake_response"

RSpec.configure { |config|
  config.before {
    RspecExtensions.json_encoder = ->(object) { JSON.generate(object) }
  }
}

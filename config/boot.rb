ENV["BUNDLE_GEMFILE"] ||= File.expand_path("../Gemfile", __dir__)

require "bundler/setup" # Set up gems listed in the Gemfile.
require "logger" # Fix for Ruby 2.7 + Rails 7: ActiveSupport::LoggerThreadSafeLevel::Logger

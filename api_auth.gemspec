# frozen_string_literal: true
require_relative "lib/api_auth/version"

Gem::Specification.new do |spec|
  spec.name          = "api_auth"
  spec.version       = ApiAuth::VERSION
  spec.authors       = ["Parth Verma"]
  spec.email         = ["parth.verma@mindbowser.com"]

  spec.summary       = "Simple token-based API authentication for Rails applications"
  spec.description   = "ApiAuth provides plug-and-play token-based authentication for Rails API applications."
  spec.homepage      = "https://github.com/parthverma/api_auth"
  spec.license       = "MIT"

  spec.required_ruby_version = ">= 2.7.0"

  spec.files = Dir.chdir(__dir__) do
    `git ls-files -z`.split("\x0")
  end

  spec.require_paths = ["lib"]

  # Runtime dependencies
  spec.add_dependency "rails", ">= 6.0"

  # Development dependencies
  spec.add_development_dependency "rspec"
end

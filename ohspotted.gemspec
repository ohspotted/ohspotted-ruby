# frozen_string_literal: true

require_relative "lib/ohspotted/version"

Gem::Specification.new do |spec|
  spec.name = "ohspotted"
  spec.version = OhSpotted::VERSION
  spec.authors = ["OhSpotted"]
  spec.email = ["contact@ohspotted.com"]

  spec.summary = "Official Ruby SDK for the OhSpotted LinkedIn change tracking API."
  spec.description = "Follow public LinkedIn profiles, company pages and jobs, and read what changed on them as signals, checked once a day."
  spec.homepage = "https://www.ohspotted.com"
  spec.license = "MIT"
  spec.required_ruby_version = ">= 3.1"

  spec.metadata = {
    "bug_tracker_uri" => "https://github.com/ohspotted/ohspotted-ruby/issues",
    "documentation_uri" => "https://www.ohspotted.com/docs",
    "homepage_uri" => spec.homepage,
    "rubygems_mfa_required" => "true",
    "source_code_uri" => "https://github.com/ohspotted/ohspotted-ruby"
  }

  spec.files = Dir["LICENSE", "README.md", "examples/**/*", "lib/**/*.rb", "sig/**/*.rbs"]
  spec.require_paths = ["lib"]
end

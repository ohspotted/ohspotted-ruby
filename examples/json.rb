# frozen_string_literal: true

require "json"
require "ohspotted"

client = OhSpotted::Client.new # reads OHSPOTTED_API_KEY
response = client.add_target(url: "https://www.linkedin.com/company/linkedin")
puts JSON.pretty_generate(response.data)

# frozen_string_literal: true

require "ohspotted"

client = OhSpotted::Client.new # reads OHSPOTTED_API_KEY
begin
  response = client.request("GET", "/account")
  puts response.data if response.json?
rescue OhSpotted::APIError => e
  warn "HTTP #{e.status}: #{e.message}"
end

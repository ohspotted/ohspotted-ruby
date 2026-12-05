# frozen_string_literal: true

# Generated from the OhSpotted OpenAPI document. Do not edit by hand.

module OhSpotted
  # Path, methods, response kind and parameter names of every documented operation.
  ENDPOINTS = {
    "add_target" => {
      path: "/targets",
      methods: ["POST"].freeze,
      response: :json,
      required: ["url"].freeze,
      params: ["url"].freeze
    }.freeze,
    "get_target" => {
      path: "/targets/{id}",
      methods: ["GET"].freeze,
      response: :json,
      required: ["id"].freeze,
      params: ["id"].freeze
    }.freeze,
    "get_usage" => {
      path: "/usage",
      methods: ["GET"].freeze,
      response: :json,
      required: [].freeze,
      params: [].freeze
    }.freeze,
    "list_signals" => {
      path: "/signals",
      methods: ["GET"].freeze,
      response: :json,
      required: [].freeze,
      params: ["limit", "unread"].freeze
    }.freeze,
    "list_target_signals" => {
      path: "/targets/{id}/signals",
      methods: ["GET"].freeze,
      response: :json,
      required: ["id"].freeze,
      params: ["id", "limit", "unread"].freeze
    }.freeze,
    "list_targets" => {
      path: "/targets",
      methods: ["GET"].freeze,
      response: :json,
      required: [].freeze,
      params: ["url", "kind", "page", "limit"].freeze
    }.freeze,
    "mark_signals_seen" => {
      path: "/signals/seen",
      methods: ["POST"].freeze,
      response: :json,
      required: [].freeze,
      params: [].freeze
    }.freeze,
    "remove_target" => {
      path: "/targets/{id}",
      methods: ["DELETE"].freeze,
      response: :json,
      required: ["id"].freeze,
      params: ["id"].freeze
    }.freeze,
    "update_target" => {
      path: "/targets/{id}",
      methods: ["PATCH"].freeze,
      response: :json,
      required: ["id"].freeze,
      params: ["id", "paused", "muted", "seen"].freeze
    }.freeze
  }.freeze
end

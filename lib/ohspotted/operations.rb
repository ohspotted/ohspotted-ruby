# frozen_string_literal: true

# Generated from the OhSpotted OpenAPI document. Do not edit by hand.

module OhSpotted
  # One method per documented endpoint. Mixed into {Client}.
  module Operations
    # Follow a page. Adds a LinkedIn profile, company page or job to the list. The first read happens shortly after, usually within minutes, and only takes the starting picture: signals are what changes after it, once a day. Needs the credits of one read (2 fo…
    #
    # +POST /targets+
    #
    # @param url [String] (required) The page's LinkedIn address, as copied from a browser (with or without https and www)
    # @param request_options [Hash, nil] +:method+ ("GET"/"POST"), +:timeout+ (seconds), +:headers+
    # @return [JsonResponse]
    def add_target(request_options: nil, **params)
      call_operation("add_target", params, request_options)
    end

    # Get a page you follow. One target, with its latest signal.
    #
    # +GET /targets/{id}+
    #
    # @param id [String] (required) id returned when the page was added
    # @param request_options [Hash, nil] +:method+ ("GET"/"POST"), +:timeout+ (seconds), +:headers+
    # @return [JsonResponse]
    def get_target(request_options: nil, **params)
      call_operation("get_target", params, request_options)
    end

    # Get your plan and credits. The plan, the credits left, how many pages are followed and how many the plan allows, and the credits the active pages use in 30 days. Everything here uses the account's own list and credits, like the app: each page followed is read once a…
    #
    # +GET /usage+
    #
    # @param request_options [Hash, nil] +:method+ ("GET"/"POST"), +:timeout+ (seconds), +:headers+
    # @return [JsonResponse]
    def get_usage(request_options: nil, **params)
      call_operation("get_usage", params, request_options)
    end

    # Read what changed on all your pages. The signals found on every page of the list since each was added, newest first: the same as The Tea in the app.
    #
    # +GET /signals+
    #
    # @param limit [Integer] Signals returned, newest first
    # @param unread [Integer] 1 (or true) for the signals not seen yet only; 0 (the default) for all of them
    # @param request_options [Hash, nil] +:method+ ("GET"/"POST"), +:timeout+ (seconds), +:headers+
    # @return [JsonResponse]
    def list_signals(request_options: nil, **params)
      call_operation("list_signals", params, request_options)
    end

    # Read what changed on a page. The signals found on one page since the account added it, newest first. A signal is a change between two daily reads: nothing is found between them, and a change made and undone between two reads is never seen.
    #
    # +GET /targets/{id}/signals+
    #
    # @param id [String] (required) id returned when the page was added
    # @param limit [Integer] Signals returned, newest first
    # @param unread [Integer] 1 (or true) for the signals not seen yet only; 0 (the default) for all of them
    # @param request_options [Hash, nil] +:method+ ("GET"/"POST"), +:timeout+ (seconds), +:headers+
    # @return [JsonResponse]
    def list_target_signals(request_options: nil, **params)
      call_operation("list_target_signals", params, request_options)
    end

    # List the pages you follow. The account's list, newest first, with each page's state and its latest signal. A target is a LinkedIn profile, company page or job followed by the account. Send url to find out whether one LinkedIn page is on the list.
    #
    # +GET /targets+
    #
    # @param url [String] Only the target that follows this LinkedIn address (with or without https, www or tracking parameters): one item, or none when the page isn't on the list
    # @param kind [String] Only this kind of page
    # @param page [Integer] Page number
    # @param limit [Integer] Targets per page
    # @param request_options [Hash, nil] +:method+ ("GET"/"POST"), +:timeout+ (seconds), +:headers+
    # @return [JsonResponse]
    def list_targets(request_options: nil, **params)
      call_operation("list_targets", params, request_options)
    end

    # Mark everything as seen. Marks every signal found so far as seen, on every page of the list. No body is needed. For one page, send seen: true to PATCH /targets/{id}.
    #
    # +POST /signals/seen+
    #
    # @param request_options [Hash, nil] +:method+ ("GET"/"POST"), +:timeout+ (seconds), +:headers+
    # @return [JsonResponse]
    def mark_signals_seen(request_options: nil, **params)
      call_operation("mark_signals_seen", params, request_options)
    end

    # Stop following a page. Takes the page off the list. Its signals are no longer shown to the account; nothing else changes for the people who follow it too.
    #
    # +DELETE /targets/{id}+
    #
    # @param id [String] (required) id returned when the page was added
    # @param request_options [Hash, nil] +:method+ ("GET"/"POST"), +:timeout+ (seconds), +:headers+
    # @return [JsonResponse]
    def remove_target(request_options: nil, **params)
      call_operation("remove_target", params, request_options)
    end

    # Pause, resume, mute or mark a page as seen. Send paused, muted and/or seen. A paused page isn't read and costs nothing; a muted page is still read and its signals are kept, but it isn't in the daily email. seen: true marks every signal found on the page so far as seen. A page paused…
    #
    # +PATCH /targets/{id}+
    #
    # @param id [String] (required) id returned when the page was added
    # @param paused [Boolean] true to pause, false to resume
    # @param muted [Boolean] true to leave it out of the email
    # @param seen [Boolean] true to mark its signals as seen; false is refused
    # @param request_options [Hash, nil] +:method+ ("GET"/"POST"), +:timeout+ (seconds), +:headers+
    # @return [JsonResponse]
    def update_target(request_options: nil, **params)
      call_operation("update_target", params, request_options)
    end
  end
end

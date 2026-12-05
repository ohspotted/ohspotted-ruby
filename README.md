# OhSpotted Ruby SDK

The official Ruby SDK for the [OhSpotted](https://www.ohspotted.com) LinkedIn change tracking API.

Follow public LinkedIn profiles, company pages and jobs, and read what changed on them as signals, checked once a day.

The SDK exposes **9 methods**, one per documented endpoint, plus a generic `request`. It only uses the Ruby standard library.

## Requirements

- Ruby 3.1 or newer

## Installation

```sh
gem install ohspotted
```

Or in your `Gemfile`:

```ruby
gem "ohspotted"
```

## Get your API key

[Sign up for OhSpotted](https://www.ohspotted.com/signup) or sign in, then copy your API key from the [dashboard](https://www.ohspotted.com/app). The client reads `ENV["OHSPOTTED_API_KEY"]` when no key is passed.

## Quick start

```ruby
require "ohspotted"

client = OhSpotted::Client.new(api_key: ENV.fetch("OHSPOTTED_API_KEY"))
response = client.add_target(url: "https://www.linkedin.com/company/linkedin")
puts response.data
```

Keyword arguments use the parameter names of the [API reference](https://www.ohspotted.com/docs). Unknown names raise `OhSpotted::SerializationError`; use `request` for undocumented parameters.

## HTTP methods

Each method uses the HTTP verb of its endpoint. `GET` and `DELETE` send parameters in the query string; `POST` and `PATCH` send them as a JSON body. Null values are never sent.

`nil` values are omitted, `false` and `0` are sent, and arrays repeat the parameter name.

## Any endpoint

```ruby
response = client.request("GET", "/account")
```

## Errors

```ruby
begin
  client.add_target(url: "https://www.linkedin.com/company/linkedin")
rescue OhSpotted::APIError => e
  warn "HTTP #{e.status}: #{e.message}"
end
```

| Error | When |
| --- | --- |
| `OhSpotted::ConfigurationError` | Missing API key, invalid options or unsupported method. |
| `OhSpotted::SerializationError` | A required parameter is missing, unknown or can't be sent. |
| `OhSpotted::TransportError` | Network failure or timeout. |
| `OhSpotted::APIError` | Non-2xx status (`status`, `error_code`, `error_message`, `response_body`, `raw_response`). `error_code` is the API's `error.code`, such as `"no_credits"` or `"target_limit"`, or `nil` when the body has none. |
| `OhSpotted::ResponseDecodingError` | A success response could not be decoded. |

All of them inherit from `OhSpotted::Error`.

## Retries

Requests are retried up to 3 times after a network error, a `408`, `500`, `502`, `503` or `504`. Other statuses, such as `400`, `401`, `402`, `404` or `429`, and client-side timeouts are not retried: the API's rate limits last until the hour (or the day) is over, and on the free plan every retry would count as a request. The delay starts at 1 second and grows 1.5× per retry (capped at 30 seconds); a `Retry-After` header wins.

```ruby
client = OhSpotted::Client.new(max_retries: 5, retry_delay: 0.5)
client.add_target(url: "https://www.linkedin.com/company/linkedin", request_options: { max_retries: 0 }) # one request without retries
```

## Batch requests

`batch` runs the block for every item on 10 threads (`concurrency:`) and returns one `BatchResult` per item, in input order. A failing item never stops the others.

```ruby
inputs = ["https://www.linkedin.com/company/linkedin", "https://www.linkedin.com/company/microsoft", "https://www.linkedin.com/company/github"]
results = client.batch(inputs, concurrency: 5) { |value| client.add_target(url: value) }
results.each do |result|
  if result.ok?
    puts result.value.data
  else
    warn "#{inputs[result.index]}: #{result.error.message}"
  end
end
```

| Constant | Default | Description |
| --- | --- | --- |
| `OhSpotted::Client::DEFAULT_CONCURRENCY` | `10` | Tasks run at the same time by batch |
| `OhSpotted::Client::DEFAULT_TIMEOUT` | `120` | Request timeout (seconds) |
| `OhSpotted::Client::MAX_RETRIES` | `3` | Retry attempts after a network error, a 408/5xx |
| `OhSpotted::Client::RETRY_BACKOFF_FACTOR` | `1.5` | Exponential backoff multiplier |
| `OhSpotted::Client::DEFAULT_RETRY_DELAY` | `1.0` | Delay before the first retry (seconds) |

## Timeouts and custom transports

```ruby
client = OhSpotted::Client.new(timeout: 60) # seconds, default 120
client.add_target(url: "https://www.linkedin.com/company/linkedin", request_options: { timeout: 30 })
```

A transport is any object with `call(method:, url:, headers:, body:, timeout:)` returning `[status, headers, body]`; the default is `OhSpotted::NetHTTPTransport`.

## Endpoints

9 methods, generated from the [OpenAPI document](https://www.ohspotted.com/openapi.json).

| Method | HTTP | Description |
| --- | --- | --- |
| `add_target` | POST `/targets` | Adds a LinkedIn profile, company page or job to the list. The first read happens shortly after, usually within minutes, and only takes the… |
| `get_target` | GET `/targets/{id}` | One target, with its latest signal. |
| `get_usage` | GET `/usage` | The plan, the credits left, how many pages are followed and how many the plan allows, and the credits the active pages use in 30 days. Ever… |
| `list_signals` | GET `/signals` | The signals found on every page of the list since each was added, newest first: the same as The Tea in the app. |
| `list_target_signals` | GET `/targets/{id}/signals` | The signals found on one page since the account added it, newest first. A signal is a change between two daily reads: nothing is found betw… |
| `list_targets` | GET `/targets` | The account's list, newest first, with each page's state and its latest signal. A target is a LinkedIn profile, company page or job followe… |
| `mark_signals_seen` | POST `/signals/seen` | Marks every signal found so far as seen, on every page of the list. No body is needed. For one page, send seen: true to PATCH /targets/{id}. |
| `remove_target` | DELETE `/targets/{id}` | Takes the page off the list. Its signals are no longer shown to the account; nothing else changes for the people who follow it too. |
| `update_target` | PATCH `/targets/{id}` | Send paused, muted and/or seen. A paused page isn't read and costs nothing; a muted page is still read and its signals are kept, but it isn… |

## All OhSpotted SDKs

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@ohspotted/sdk`](https://www.npmjs.com/package/@ohspotted/sdk) | `npm install @ohspotted/sdk` |
| Python | [`ohspotted`](https://pypi.org/project/ohspotted/) | `pip install ohspotted` |
| Go | [`ohspotted-go`](https://pkg.go.dev/github.com/ohspotted/ohspotted-go) | `go get github.com/ohspotted/ohspotted-go` |
| .NET | [`OhSpotted`](https://www.nuget.org/packages/OhSpotted) | `dotnet add package OhSpotted` |
| Ruby | [`ohspotted`](https://rubygems.org/gems/ohspotted) | `gem install ohspotted` |
| PHP | [`ohspotted/sdk`](https://packagist.org/packages/ohspotted/sdk) | `composer require ohspotted/sdk` |
| Java | [`ohspotted-java`](https://github.com/ohspotted/ohspotted-java) | build from source, see its README |
| CLI | [`@ohspotted/cli`](https://www.npmjs.com/package/@ohspotted/cli) | `npm install -g @ohspotted/cli` |
| MCP server | [`@ohspotted/mcp`](https://www.npmjs.com/package/@ohspotted/mcp) | `npx -y @ohspotted/mcp` |

## Trademarks

LinkedIn® is a registered trademark of LinkedIn Corporation. OhSpotted is not affiliated with, endorsed or sponsored by LinkedIn.

## License

MIT — see [LICENSE](LICENSE).

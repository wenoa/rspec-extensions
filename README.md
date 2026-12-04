# RSpec Extensions

## Usage

```ruby
gem "rspec_extensions", github: "wenoa/rspec-extensions", group: :test
```

In `spec_helper.rb`:

```ruby
require "rspec_extensions"

RspecExtensions.json_encoder = ->(object) { ActiveSupport::JSON.encode(object) }
```

## Matchers

- `execute_in_less_than(seconds)` — the block runs in less than the given time.
- `be_json_response_of(expected)` — the response body matches the expected JSON.
- `be_json_satisfying { |json| ... }` — the parsed response body satisfies the block.
- `be_uri_encoded_json_of(expected)` — the URL-encoded string matches the expected JSON.
- `be_a_page_with(*items).out_of(total)` — paginated response: status `200`, content and `Total-Items` header.

The JSON matchers require `RspecExtensions.json_encoder` (a callable returning a JSON string) to be configured.

## Formatters

- `RspecExtensions::NumberedDocumentation` — the `documentation` output with each example's position and the suite's total in front of it (`12/2500 can be cancelled`), to follow a long run in a CI log:

  ```sh
  rspec --format RspecExtensions::NumberedDocumentation
  ```

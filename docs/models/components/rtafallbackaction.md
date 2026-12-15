# RTAFallbackAction

The result Moov sends to the card network when a fallback applies.

## Example Usage

```ruby
require "moov_ruby"

value = RTAFallbackAction::USE_PRELIMINARY

# Open enum: use .deserialize() to create instances from custom string values
custom = RTAFallbackAction.deserialize("custom_value")
```


## Values

| Name              | Value             |
| ----------------- | ----------------- |
| `USE_PRELIMINARY` | use-preliminary   |
| `DECLINE`         | decline           |
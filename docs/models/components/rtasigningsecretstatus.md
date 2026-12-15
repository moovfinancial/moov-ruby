# RTASigningSecretStatus

Where a signing secret is in its rotation.

## Example Usage

```ruby
require "moov_ruby"

value = RTASigningSecretStatus::PRIMARY

# Open enum: use .deserialize() to create instances from custom string values
custom = RTASigningSecretStatus.deserialize("custom_value")
```


## Values

| Name        | Value       |
| ----------- | ----------- |
| `PRIMARY`   | primary     |
| `SECONDARY` | secondary   |
| `RETIRED`   | retired     |
# RTALedgerType

Which system holds the card balances.

## Example Usage

```ruby
require "moov_ruby"

value = RTALedgerType::MOOV

# Open enum: use .deserialize() to create instances from custom string values
custom = RTALedgerType.deserialize("custom_value")
```


## Values

| Name       | Value      |
| ---------- | ---------- |
| `MOOV`     | moov       |
| `EXTERNAL` | external   |
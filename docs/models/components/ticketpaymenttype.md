# TicketPaymentType

The type of the reported payment.

## Example Usage

```ruby
require "moov_ruby"

value = TicketPaymentType::PAYOUT

# Open enum: use .deserialize() to create instances from custom string values
custom = TicketPaymentType.deserialize("custom_value")
```


## Values

| Name      | Value     |
| --------- | --------- |
| `PAYOUT`  | payout    |
| `REQUEST` | request   |
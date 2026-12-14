# NetworkIdentifierCardBrand

The card brand for a network identifier.

## Example Usage

```ruby
require "moov_ruby"

value = NetworkIdentifierCardBrand::VISA

# Open enum: use .deserialize() to create instances from custom string values
custom = NetworkIdentifierCardBrand.deserialize("custom_value")
```


## Values

| Name         | Value        |
| ------------ | ------------ |
| `VISA`       | visa         |
| `MASTERCARD` | mastercard   |
| `DISCOVER`   | discover     |
| `AMEX`       | amex         |
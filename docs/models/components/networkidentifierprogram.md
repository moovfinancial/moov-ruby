# NetworkIdentifierProgram

The card program for a network identifier. `card-present` is returned when a separate enabled card-present assignment exists; once consolidated into a single acquiring assignment, only `acquiring` is returned.

## Example Usage

```ruby
require "moov_ruby"

value = NetworkIdentifierProgram::ACQUIRING

# Open enum: use .deserialize() to create instances from custom string values
custom = NetworkIdentifierProgram.deserialize("custom_value")
```


## Values

| Name           | Value          |
| -------------- | -------------- |
| `ACQUIRING`    | acquiring      |
| `PUSH`         | push           |
| `PULL`         | pull           |
| `CARD_PRESENT` | card-present   |
# MonthlyVolumeRange

  The expected total dollar amount of transactions a business will process in a typical month, expressed as a range in US dollars.
  
  Each range includes its lower bound and excludes its upper bound. For example, `10k-50k` covers monthly volume of at least $10,000 and less than $50,000.

## Example Usage

```ruby
require "moov_ruby"

value = MonthlyVolumeRange::UNDER_10K

# Open enum: use .deserialize() to create instances from custom string values
custom = MonthlyVolumeRange.deserialize("custom_value")
```


## Values

| Name                          | Value                         |
| ----------------------------- | ----------------------------- |
| `UNDER_10K`                   | under-10k                     |
| `TENK_50K`                    | 10k-50k                       |
| `FIFTYK_100K`                 | 50k-100k                      |
| `ONE_HUNDREDK_250K`           | 100k-250k                     |
| `TWO_HUNDRED_AND_FIFTYK_500K` | 250k-500k                     |
| `FIVE_HUNDREDK_1M`            | 500k-1m                       |
| `ONEM_5M`                     | 1m-5m                         |
| `OVER_5M`                     | over-5m                       |
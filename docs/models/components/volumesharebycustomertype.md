# VolumeShareByCustomerType

The percentage of transactions by customer type. The percentages should total 100.


## Fields

| Field                                                                                           | Type                                                                                            | Required                                                                                        | Description                                                                                     |
| ----------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------- |
| `business`                                                                                      | *T.nilable(::Integer)*                                                                          | :heavy_minus_sign:                                                                              | Percentage of transactions with business customers (B2B). Minimum value is 0, maximum is 100.   |
| `consumer`                                                                                      | *T.nilable(::Integer)*                                                                          | :heavy_minus_sign:                                                                              | Percentage of transactions with consumers (B2C). Minimum value is 0, maximum is 100.            |
| `p2p`                                                                                           | *T.nilable(::Integer)*                                                                          | :heavy_minus_sign:                                                                              | Percentage of transactions that are person-to-person (P2P). Minimum value is 0, maximum is 100. |
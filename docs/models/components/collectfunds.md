# CollectFunds

Underwriting data for the collect-funds capabilities, grouped by payment method.


## Fields

| Field                                                                                                      | Type                                                                                                       | Required                                                                                                   | Description                                                                                                |
| ---------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------- |
| `ach`                                                                                                      | [T.nilable(Models::Components::CollectFundsAch)](../../models/shared/collectfundsach.md)                   | :heavy_minus_sign:                                                                                         | Underwriting data for the `collect-funds.ach` capability.                                                  |
| `card_payments`                                                                                            | [T.nilable(Models::Components::CollectFundsCardPayments)](../../models/shared/collectfundscardpayments.md) | :heavy_minus_sign:                                                                                         | Underwriting data for the `collect-funds.card-payments` capability.                                        |
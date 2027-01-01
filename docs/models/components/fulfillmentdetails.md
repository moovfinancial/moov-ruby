# FulfillmentDetails

Details about how the business fulfills orders.


## Fields

| Field                                                                           | Type                                                                            | Required                                                                        | Description                                                                     |
| ------------------------------------------------------------------------------- | ------------------------------------------------------------------------------- | ------------------------------------------------------------------------------- | ------------------------------------------------------------------------------- |
| `has_physical_goods`                                                            | *T::Boolean*                                                                    | :heavy_check_mark:                                                              | Whether the business sells physical goods.                                      |
| `is_shipping_product`                                                           | *T::Boolean*                                                                    | :heavy_check_mark:                                                              | Whether the business ships products to its customers.                           |
| `shipment_duration_days`                                                        | *::Integer*                                                                     | :heavy_check_mark:                                                              | The typical number of days it takes to ship an order.                           |
| `return_policy`                                                                 | [Models::Components::ReturnPolicyType](../../models/shared/returnpolicytype.md) | :heavy_check_mark:                                                              | The business's return policy.                                                   |
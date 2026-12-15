# TicketPaymentReport

A payment report that a ticket was created from.


## Fields

| Field                                                                                   | Type                                                                                    | Required                                                                                | Description                                                                             |
| --------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------- |
| `reason`                                                                                | *::String*                                                                              | :heavy_check_mark:                                                                      | Why the payment was reported, such as `sent-by-mistake` or `suspected-scam`.            |
| `subreason`                                                                             | *T.nilable(::String)*                                                                   | :heavy_minus_sign:                                                                      | A more specific reason, such as `wrong-person` or `wrong-amount` for `sent-by-mistake`. |
| `payment_id`                                                                            | *::String*                                                                              | :heavy_check_mark:                                                                      | ID of the reported payment.                                                             |
| `payment_type`                                                                          | [Models::Components::TicketPaymentType](../../models/shared/ticketpaymenttype.md)       | :heavy_check_mark:                                                                      | Whether the reported payment is a payout or a request.                                  |
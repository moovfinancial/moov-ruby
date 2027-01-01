# PaymentLinks

## Overview

### Available Operations

* [create](#create) - Create a payment link that allows an end user to make a payment on Moov's hosted payment link page.

To access this endpoint using an [access token](https://docs.moov.io/api/authentication/access-tokens/) 
you'll need to specify the `/accounts/{accountID}/transfers.write` scope.
* [list](#list) - List all the payment links created under a Moov account.

To access this endpoint using an [access token](https://docs.moov.io/api/authentication/access-tokens/) 
you'll need to specify the `/accounts/{accountID}/transfers.read` scope.
* [get](#get) - Retrieve a payment link by code.

To access this endpoint using an [access token](https://docs.moov.io/api/authentication/access-tokens/) 
you'll need to specify the `/accounts/{accountID}/transfers.read` scope.
* [update](#update) - Update a payment link.

To access this endpoint using an [access token](https://docs.moov.io/api/authentication/access-tokens/)
you'll need to specify the `/accounts/{accountID}/transfers.write` scope.
* [disable](#disable) - Disable a payment link.

To access this endpoint using an [access token](https://docs.moov.io/api/authentication/access-tokens/) 
you'll need to specify the `/accounts/{accountID}/transfers.write` scope.
* [get_qr_code](#get_qr_code) - Retrieve the payment link encoded in a QR code. 

Use the `Accept` header to specify the format of the response. Supported formats are `application/json` and `image/png`.

To access this endpoint using an [access token](https://docs.moov.io/api/authentication/access-tokens/) 
you'll need to specify the `/accounts/{accountID}/transfers.write` scope.

## create

Create a payment link that allows an end user to make a payment on Moov's hosted payment link page.

To access this endpoint using an [access token](https://docs.moov.io/api/authentication/access-tokens/) 
you'll need to specify the `/accounts/{accountID}/transfers.write` scope.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="createPaymentLink" method="post" path="/accounts/{accountID}/payment-links" -->
```ruby
require 'moov_ruby'

Models = ::Moov::Models
s = ::Moov::Client.new(
  security: Models::Components::Security.new(
    username: '',
    password: ''
  )
)
res = s.payment_links.create(account_id: 'cc1d04a8-03b1-4600-b675-e6180d574074', create_payment_link: Models::Components::CreatePaymentLink.new(
  partner_account_id: 'd290f1ee-6c54-4b01-90e6-d701748f0851',
  merchant_payment_method_id: '4c4e7f8e-81f4-4f3d-8f6f-6f6e7f8e4c4e',
  amount: Models::Components::Amount.new(
    currency: 'USD',
    value: 2500
  ),
  display: Models::Components::PaymentLinkDisplayOptions.new(
    title: 'Claim your payout',
    description: 'Q3 rebate payout.',
    call_to_action: Models::Components::CallToAction::CONFIRM
  ),
  payout: Models::Components::PaymentLinkPayoutDetails.new(
    allowed_methods: [
      Models::Components::DisbursementPaymentMethodType::PUSH_TO_CARD,
      Models::Components::DisbursementPaymentMethodType::PUSH_TO_APPLE_PAY,
      Models::Components::DisbursementPaymentMethodType::RTP_CREDIT,
      Models::Components::DisbursementPaymentMethodType::ACH_CREDIT_STANDARD,
    ],
    recipient: Models::Components::PayoutRecipient.new(
      email: 'jordan@example.com'
    ),
    push_options: Models::Components::PushOptions.new(
      allowed_speeds: [
        Models::Components::PushDeliverySpeed::INSTANT,
        Models::Components::PushDeliverySpeed::DEFERRED,
      ],
      deferred_by: '24h'
    ),
    fee_paid_by: {
      'deferred-push-to-card' => Models::Components::FeePaidBy::SOURCE,
      'instant-push-to-apple-pay' => Models::Components::FeePaidBy::DESTINATION,
      'instant-push-to-card' => Models::Components::FeePaidBy::DESTINATION,
      'rtp-credit' => Models::Components::FeePaidBy::DESTINATION,
    }
  )
))

unless res.payment_link.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           | Type                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                | Required                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            | Description                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         | Example                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
| ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `account_id`                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        | *::String*                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          | :heavy_check_mark:                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  | The merchant account ID.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     |
| `create_payment_link`                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               | [Models::Components::CreatePaymentLink](../../models/shared/createpaymentlink.md)                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   | :heavy_check_mark:                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  | N/A                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 | {<br/>"partnerAccountID": "d290f1ee-6c54-4b01-90e6-d701748f0851",<br/>"merchantPaymentMethodID": "4c4e7f8e-81f4-4f3d-8f6f-6f6e7f8e4c4e",<br/>"amount": {<br/>"currency": "USD",<br/>"value": 2500<br/>},<br/>"display": {<br/>"title": "Claim your payout",<br/>"description": "Q3 rebate payout.",<br/>"callToAction": "confirm"<br/>},<br/>"payout": {<br/>"allowedMethods": [<br/>"push-to-card",<br/>"push-to-apple-pay",<br/>"rtp-credit",<br/>"ach-credit-standard"<br/>],<br/>"pushOptions": {<br/>"allowedSpeeds": [<br/>"instant",<br/>"deferred"<br/>],<br/>"deferredBy": "24h"<br/>},<br/>"recipient": {<br/>"email": "jordan@example.com"<br/>},<br/>"feePaidBy": {<br/>"instant-push-to-card": "destination",<br/>"deferred-push-to-card": "source",<br/>"instant-push-to-apple-pay": "destination",<br/>"rtp-credit": "destination"<br/>}<br/>}<br/>} |

### Response

**[T.nilable(Models::Operations::CreatePaymentLinkResponse)](../../models/operations/createpaymentlinkresponse.md)**

### Errors

| Error Type                             | Status Code                            | Content Type                           |
| -------------------------------------- | -------------------------------------- | -------------------------------------- |
| Models::Errors::GenericError           | 400, 409                               | application/json                       |
| Models::Errors::CreatePaymentLinkError | 422                                    | application/json                       |
| Errors::APIError                       | 4XX, 5XX                               | \*/\*                                  |

## list

List all the payment links created under a Moov account.

To access this endpoint using an [access token](https://docs.moov.io/api/authentication/access-tokens/) 
you'll need to specify the `/accounts/{accountID}/transfers.read` scope.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="listPaymentLinks" method="get" path="/accounts/{accountID}/payment-links" -->
```ruby
require 'moov_ruby'

Models = ::Moov::Models
s = ::Moov::Client.new(
  security: Models::Components::Security.new(
    username: '',
    password: ''
  )
)
res = s.payment_links.list(account_id: 'd1039e6d-21ee-4a29-8adf-1dd2a6625a0d', skip: 60, count: 20)

unless res.payment_links.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                   | Type                                                                                                        | Required                                                                                                    | Description                                                                                                 | Example                                                                                                     |
| ----------------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------- |
| `account_id`                                                                                                | *::String*                                                                                                  | :heavy_check_mark:                                                                                          | The merchant account ID.                                                                                    |                                                                                                             |
| `skip`                                                                                                      | *T.nilable(::Integer)*                                                                                      | :heavy_minus_sign:                                                                                          | The number of entries to skip when paginating a large result set. When omitted, the server defaults to `0`. | 60                                                                                                          |
| `count`                                                                                                     | *T.nilable(::Integer)*                                                                                      | :heavy_minus_sign:                                                                                          | Maximum number of results to return per page. When omitted, the server defaults to `200`.                   | 20                                                                                                          |
| `types`                                                                                                     | T::Array<[Models::Components::PaymentLinkType](../../models/shared/paymentlinktype.md)>                     | :heavy_minus_sign:                                                                                          | A comma-separated list of payment link types to filter results.                                             |                                                                                                             |

### Response

**[T.nilable(Models::Operations::ListPaymentLinksResponse)](../../models/operations/listpaymentlinksresponse.md)**

### Errors

| Error Type       | Status Code      | Content Type     |
| ---------------- | ---------------- | ---------------- |
| Errors::APIError | 4XX, 5XX         | \*/\*            |

## get

Retrieve a payment link by code.

To access this endpoint using an [access token](https://docs.moov.io/api/authentication/access-tokens/) 
you'll need to specify the `/accounts/{accountID}/transfers.read` scope.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="getPaymentLink" method="get" path="/accounts/{accountID}/payment-links/{paymentLinkCode}" -->
```ruby
require 'moov_ruby'

Models = ::Moov::Models
s = ::Moov::Client.new(
  security: Models::Components::Security.new(
    username: '',
    password: ''
  )
)
res = s.payment_links.get(account_id: '323f95b1-3798-4203-8a73-5c8668a9226e', payment_link_code: 'uc7ZYKrMhi')

unless res.payment_link.nil?
  # handle response
end

```

### Parameters

| Parameter                | Type                     | Required                 | Description              | Example                  |
| ------------------------ | ------------------------ | ------------------------ | ------------------------ | ------------------------ |
| `account_id`             | *::String*               | :heavy_check_mark:       | The merchant account ID. |                          |
| `payment_link_code`      | *::String*               | :heavy_check_mark:       | N/A                      | uc7ZYKrMhi               |

### Response

**[T.nilable(Models::Operations::GetPaymentLinkResponse)](../../models/operations/getpaymentlinkresponse.md)**

### Errors

| Error Type       | Status Code      | Content Type     |
| ---------------- | ---------------- | ---------------- |
| Errors::APIError | 4XX, 5XX         | \*/\*            |

## update

Update a payment link.

To access this endpoint using an [access token](https://docs.moov.io/api/authentication/access-tokens/)
you'll need to specify the `/accounts/{accountID}/transfers.write` scope.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="updatePaymentLink" method="patch" path="/accounts/{accountID}/payment-links/{paymentLinkCode}" -->
```ruby
require 'moov_ruby'

Models = ::Moov::Models
s = ::Moov::Client.new(
  security: Models::Components::Security.new(
    username: '',
    password: ''
  )
)
res = s.payment_links.update(account_id: 'ddad6613-2350-446a-883b-f76abb2cd4ea', payment_link_code: 'uc7ZYKrMhi', update_payment_link: Models::Components::UpdatePaymentLink.new(
  amount: Models::Components::AmountUpdate.new(
    currency: 'USD',
    value: 12_099
  ),
  payout: Models::Components::PaymentLinkPayoutDetailsUpdate.new(
    allowed_methods: [
      Models::Components::DisbursementPaymentMethodType::PUSH_TO_CARD,
      Models::Components::DisbursementPaymentMethodType::RTP_CREDIT,
    ],
    recipient: Models::Components::PayoutRecipient.new(
      email: 'jordan@example.com'
    ),
    fee_paid_by: {
      'deferred-push-to-card' => Models::Components::FeePaidBy::SOURCE,
      'instant-push-to-card' => Models::Components::FeePaidBy::DESTINATION,
      'rtp-credit' => Models::Components::FeePaidBy::DESTINATION,
    }
  )
))

unless res.payment_link.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                                                                                                                                                                                     | Type                                                                                                                                                                                                                                                                                          | Required                                                                                                                                                                                                                                                                                      | Description                                                                                                                                                                                                                                                                                   | Example                                                                                                                                                                                                                                                                                       |
| --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `account_id`                                                                                                                                                                                                                                                                                  | *::String*                                                                                                                                                                                                                                                                                    | :heavy_check_mark:                                                                                                                                                                                                                                                                            | The merchant account ID.                                                                                                                                                                                                                                                                      |                                                                                                                                                                                                                                                                                               |
| `payment_link_code`                                                                                                                                                                                                                                                                           | *::String*                                                                                                                                                                                                                                                                                    | :heavy_check_mark:                                                                                                                                                                                                                                                                            | N/A                                                                                                                                                                                                                                                                                           | uc7ZYKrMhi                                                                                                                                                                                                                                                                                    |
| `update_payment_link`                                                                                                                                                                                                                                                                         | [Models::Components::UpdatePaymentLink](../../models/shared/updatepaymentlink.md)                                                                                                                                                                                                             | :heavy_check_mark:                                                                                                                                                                                                                                                                            | N/A                                                                                                                                                                                                                                                                                           | {<br/>"amount": {<br/>"currency": "USD",<br/>"value": 12099<br/>},<br/>"payout": {<br/>"allowedMethods": [<br/>"push-to-card",<br/>"rtp-credit"<br/>],<br/>"recipient": {<br/>"email": "jordan@example.com"<br/>},<br/>"feePaidBy": {<br/>"instant-push-to-card": "destination",<br/>"deferred-push-to-card": "source",<br/>"rtp-credit": "destination"<br/>}<br/>}<br/>} |

### Response

**[T.nilable(Models::Operations::UpdatePaymentLinkResponse)](../../models/operations/updatepaymentlinkresponse.md)**

### Errors

| Error Type                             | Status Code                            | Content Type                           |
| -------------------------------------- | -------------------------------------- | -------------------------------------- |
| Models::Errors::GenericError           | 400, 409                               | application/json                       |
| Models::Errors::UpdatePaymentLinkError | 422                                    | application/json                       |
| Errors::APIError                       | 4XX, 5XX                               | \*/\*                                  |

## disable

Disable a payment link.

To access this endpoint using an [access token](https://docs.moov.io/api/authentication/access-tokens/) 
you'll need to specify the `/accounts/{accountID}/transfers.write` scope.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="disablePaymentLink" method="delete" path="/accounts/{accountID}/payment-links/{paymentLinkCode}" -->
```ruby
require 'moov_ruby'

Models = ::Moov::Models
s = ::Moov::Client.new(
  security: Models::Components::Security.new(
    username: '',
    password: ''
  )
)
res = s.payment_links.disable(account_id: 'c1cf000d-0dd9-4dec-bd5e-a88e135adf82', payment_link_code: 'uc7ZYKrMhi')

if res.status_code == 200
  # handle response
end

```

### Parameters

| Parameter                | Type                     | Required                 | Description              | Example                  |
| ------------------------ | ------------------------ | ------------------------ | ------------------------ | ------------------------ |
| `account_id`             | *::String*               | :heavy_check_mark:       | The merchant account ID. |                          |
| `payment_link_code`      | *::String*               | :heavy_check_mark:       | N/A                      | uc7ZYKrMhi               |

### Response

**[T.nilable(Models::Operations::DisablePaymentLinkResponse)](../../models/operations/disablepaymentlinkresponse.md)**

### Errors

| Error Type       | Status Code      | Content Type     |
| ---------------- | ---------------- | ---------------- |
| Errors::APIError | 4XX, 5XX         | \*/\*            |

## get_qr_code

Retrieve the payment link encoded in a QR code. 

Use the `Accept` header to specify the format of the response. Supported formats are `application/json` and `image/png`.

To access this endpoint using an [access token](https://docs.moov.io/api/authentication/access-tokens/) 
you'll need to specify the `/accounts/{accountID}/transfers.write` scope.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="getPaymentLinkQRCode" method="get" path="/accounts/{accountID}/payment-links/{paymentLinkCode}/qrcode" -->
```ruby
require 'moov_ruby'

Models = ::Moov::Models
s = ::Moov::Client.new(
  security: Models::Components::Security.new(
    username: '',
    password: ''
  )
)
res = s.payment_links.get_qr_code(account_id: '2f01a42a-aa5a-424f-9f47-6f8999ed05dc', payment_link_code: 'uc7ZYKrMhi')

unless res.qr_code.nil?
  # handle response
end

```

### Parameters

| Parameter                | Type                     | Required                 | Description              | Example                  |
| ------------------------ | ------------------------ | ------------------------ | ------------------------ | ------------------------ |
| `account_id`             | *::String*               | :heavy_check_mark:       | The merchant account ID. |                          |
| `payment_link_code`      | *::String*               | :heavy_check_mark:       | N/A                      | uc7ZYKrMhi               |

### Response

**[T.nilable(Models::Operations::GetPaymentLinkQRCodeResponse)](../../models/operations/getpaymentlinkqrcoderesponse.md)**

### Errors

| Error Type       | Status Code      | Content Type     |
| ---------------- | ---------------- | ---------------- |
| Errors::APIError | 4XX, 5XX         | \*/\*            |
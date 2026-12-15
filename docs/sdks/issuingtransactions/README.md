# IssuingTransactions

## Overview

### Available Operations

* [create_rta_config](#create_rta_config) - Create the account's real-time authorization (RTA) configuration.

To access this endpoint using an [access token](https://docs.moov.io/api/authentication/access-tokens/)
you'll need to specify the `/accounts/{accountID}/issued-cards.write` scope.
* [get_rta_config](#get_rta_config) - Retrieve the account's real-time authorization configuration, including Moov's defaults where applicable for unset values.

To access this endpoint using an [access token](https://docs.moov.io/api/authentication/access-tokens/)
you'll need to specify the `/accounts/{accountID}/issued-cards.read` scope.
* [update_rta_config](#update_rta_config) - Update the account's real-time authorization configuration.

To access this endpoint using an [access token](https://docs.moov.io/api/authentication/access-tokens/)
you'll need to specify the `/accounts/{accountID}/issued-cards.write` scope.
* [create_rta_signing_secret](#create_rta_signing_secret) - Generate a new primary signing secret. The previous primary secret becomes the secondary secret, and any
earlier secondary secret is retired. The response is the only time Moov returns the secret value.

Requires an existing configuration.

To access this endpoint using an [access token](https://docs.moov.io/api/authentication/access-tokens/)
you'll need to specify the `/accounts/{accountID}/issued-cards.write` scope.
* [list_rta_signing_secrets](#list_rta_signing_secrets) - List the account's signing secrets. Secret values are not returned.

To access this endpoint using an [access token](https://docs.moov.io/api/authentication/access-tokens/)
you'll need to specify the `/accounts/{accountID}/issued-cards.read` scope.
* [retire_rta_signing_secret](#retire_rta_signing_secret) - Retire a secondary signing secret after you stop using it to verify messages, so Moov stops signing with it.

If you do not retire it, Moov retires it when you generate the next secret.

You cannot retire the primary secret. Generate a new one instead.

To access this endpoint using an [access token](https://docs.moov.io/api/authentication/access-tokens/)
you'll need to specify the `/accounts/{accountID}/issued-cards.write` scope.
* [list_activity](#list_activity) - List issued card activity associated with a Moov account.

Activity includes authorizations and settlements in a single list.

To access this endpoint using an [access token](https://docs.moov.io/api/authentication/access-tokens/)
you'll need to specify the `/accounts/{accountID}/issued-cards.read` scope.
* [get_activity](#get_activity) - Retrieve a single issued card activity associated with a Moov account.

To access this endpoint using an [access token](https://docs.moov.io/api/authentication/access-tokens/)
you'll need to specify the `/accounts/{accountID}/issued-cards.read` scope.
* [list_authorizations](#list_authorizations) - List issued card authorizations associated with a Moov account.

To access this endpoint using an [access token](https://docs.moov.io/api/authentication/access-tokens/) 
you'll need to specify the `/accounts/{accountID}/issued-cards.read` scope.
* [get_authorization](#get_authorization) - Retrieves details of an authorization associated with a specific Moov account.

To access this endpoint using an [access token](https://docs.moov.io/api/authentication/access-tokens/) 
you'll need to specify the `/accounts/{accountID}/issued-cards.read` scope.
* [list_authorization_events](#list_authorization_events) - List card network and Moov platform events that affect the authorization and its hold on a wallet balance.

To access this endpoint using an [access token](https://docs.moov.io/api/authentication/access-tokens/) 
you'll need to specify the `/accounts/{accountID}/issued-cards.read` scope.
* [list](#list) - List issued card transactions associated with a Moov account.

To access this endpoint using an [access token](https://docs.moov.io/api/authentication/access-tokens/) 
you'll need to specify the `/accounts/{accountID}/issued-cards.read` scope.
* [get](#get) - Retrieves details of an issued card transaction associated with a specific Moov account.

To access this endpoint using an [access token](https://docs.moov.io/api/authentication/access-tokens/) 
you'll need to specify the `/accounts/{accountID}/issued-cards.read` scope.

## create_rta_config

Create the account's real-time authorization (RTA) configuration.

To access this endpoint using an [access token](https://docs.moov.io/api/authentication/access-tokens/)
you'll need to specify the `/accounts/{accountID}/issued-cards.write` scope.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="createRTAConfig" method="post" path="/issuing/real-time-authorization/{accountID}/config" -->
```ruby
require 'moov_ruby'

Models = ::Moov::Models
s = ::Moov::Client.new(
  security: Models::Components::Security.new(
    username: '',
    password: ''
  )
)
res = s.issuing_transactions.create_rta_config(account_id: '<id>', create_rta_config: Models::Components::CreateRTAConfig.new(
  notification_url: 'https://royal-precedent.info'
))

unless res.rta_config.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                     | Type                                                                          | Required                                                                      | Description                                                                   |
| ----------------------------------------------------------------------------- | ----------------------------------------------------------------------------- | ----------------------------------------------------------------------------- | ----------------------------------------------------------------------------- |
| `account_id`                                                                  | *::String*                                                                    | :heavy_check_mark:                                                            | The Moov account that receives real-time authorization (RTA) messages.        |
| `create_rta_config`                                                           | [Models::Components::CreateRTAConfig](../../models/shared/creatertaconfig.md) | :heavy_check_mark:                                                            | N/A                                                                           |

### Response

**[T.nilable(Models::Operations::CreateRTAConfigResponse)](../../models/operations/creatertaconfigresponse.md)**

### Errors

| Error Type                     | Status Code                    | Content Type                   |
| ------------------------------ | ------------------------------ | ------------------------------ |
| Models::Errors::GenericError   | 400, 409                       | application/json               |
| Models::Errors::RTAConfigError | 422                            | application/json               |
| Errors::APIError               | 4XX, 5XX                       | \*/\*                          |

## get_rta_config

Retrieve the account's real-time authorization configuration, including Moov's defaults where applicable for unset values.

To access this endpoint using an [access token](https://docs.moov.io/api/authentication/access-tokens/)
you'll need to specify the `/accounts/{accountID}/issued-cards.read` scope.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="getRTAConfig" method="get" path="/issuing/real-time-authorization/{accountID}/config" -->
```ruby
require 'moov_ruby'

Models = ::Moov::Models
s = ::Moov::Client.new(
  security: Models::Components::Security.new(
    username: '',
    password: ''
  )
)
res = s.issuing_transactions.get_rta_config(account_id: '<id>')

unless res.rta_config.nil?
  # handle response
end

```

### Parameters

| Parameter                                                              | Type                                                                   | Required                                                               | Description                                                            |
| ---------------------------------------------------------------------- | ---------------------------------------------------------------------- | ---------------------------------------------------------------------- | ---------------------------------------------------------------------- |
| `account_id`                                                           | *::String*                                                             | :heavy_check_mark:                                                     | The Moov account that receives real-time authorization (RTA) messages. |

### Response

**[T.nilable(Models::Operations::GetRTAConfigResponse)](../../models/operations/getrtaconfigresponse.md)**

### Errors

| Error Type       | Status Code      | Content Type     |
| ---------------- | ---------------- | ---------------- |
| Errors::APIError | 4XX, 5XX         | \*/\*            |

## update_rta_config

Update the account's real-time authorization configuration.

To access this endpoint using an [access token](https://docs.moov.io/api/authentication/access-tokens/)
you'll need to specify the `/accounts/{accountID}/issued-cards.write` scope.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="updateRTAConfig" method="patch" path="/issuing/real-time-authorization/{accountID}/config" -->
```ruby
require 'moov_ruby'

Models = ::Moov::Models
s = ::Moov::Client.new(
  security: Models::Components::Security.new(
    username: '',
    password: ''
  )
)
res = s.issuing_transactions.update_rta_config(account_id: '<id>', update_rta_config: Models::Components::UpdateRTAConfig.new)

unless res.rta_config.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                     | Type                                                                          | Required                                                                      | Description                                                                   |
| ----------------------------------------------------------------------------- | ----------------------------------------------------------------------------- | ----------------------------------------------------------------------------- | ----------------------------------------------------------------------------- |
| `account_id`                                                                  | *::String*                                                                    | :heavy_check_mark:                                                            | The Moov account that receives real-time authorization (RTA) messages.        |
| `update_rta_config`                                                           | [Models::Components::UpdateRTAConfig](../../models/shared/updatertaconfig.md) | :heavy_check_mark:                                                            | N/A                                                                           |

### Response

**[T.nilable(Models::Operations::UpdateRTAConfigResponse)](../../models/operations/updatertaconfigresponse.md)**

### Errors

| Error Type                     | Status Code                    | Content Type                   |
| ------------------------------ | ------------------------------ | ------------------------------ |
| Models::Errors::GenericError   | 400, 409                       | application/json               |
| Models::Errors::RTAConfigError | 422                            | application/json               |
| Errors::APIError               | 4XX, 5XX                       | \*/\*                          |

## create_rta_signing_secret

Generate a new primary signing secret. The previous primary secret becomes the secondary secret, and any
earlier secondary secret is retired. The response is the only time Moov returns the secret value.

Requires an existing configuration.

To access this endpoint using an [access token](https://docs.moov.io/api/authentication/access-tokens/)
you'll need to specify the `/accounts/{accountID}/issued-cards.write` scope.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="createRTASigningSecret" method="post" path="/issuing/real-time-authorization/{accountID}/signing-secrets" -->
```ruby
require 'moov_ruby'

Models = ::Moov::Models
s = ::Moov::Client.new(
  security: Models::Components::Security.new(
    username: '',
    password: ''
  )
)
res = s.issuing_transactions.create_rta_signing_secret(account_id: '<id>')

unless res.created_rta_signing_secret.nil?
  # handle response
end

```

### Parameters

| Parameter                                                              | Type                                                                   | Required                                                               | Description                                                            |
| ---------------------------------------------------------------------- | ---------------------------------------------------------------------- | ---------------------------------------------------------------------- | ---------------------------------------------------------------------- |
| `account_id`                                                           | *::String*                                                             | :heavy_check_mark:                                                     | The Moov account that receives real-time authorization (RTA) messages. |

### Response

**[T.nilable(Models::Operations::CreateRTASigningSecretResponse)](../../models/operations/creatertasigningsecretresponse.md)**

### Errors

| Error Type                   | Status Code                  | Content Type                 |
| ---------------------------- | ---------------------------- | ---------------------------- |
| Models::Errors::GenericError | 400, 409                     | application/json             |
| Errors::APIError             | 4XX, 5XX                     | \*/\*                        |

## list_rta_signing_secrets

List the account's signing secrets. Secret values are not returned.

To access this endpoint using an [access token](https://docs.moov.io/api/authentication/access-tokens/)
you'll need to specify the `/accounts/{accountID}/issued-cards.read` scope.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="listRTASigningSecrets" method="get" path="/issuing/real-time-authorization/{accountID}/signing-secrets" -->
```ruby
require 'moov_ruby'

Models = ::Moov::Models
s = ::Moov::Client.new(
  security: Models::Components::Security.new(
    username: '',
    password: ''
  )
)
res = s.issuing_transactions.list_rta_signing_secrets(account_id: '<id>')

unless res.rta_signing_secrets.nil?
  # handle response
end

```

### Parameters

| Parameter                                                              | Type                                                                   | Required                                                               | Description                                                            |
| ---------------------------------------------------------------------- | ---------------------------------------------------------------------- | ---------------------------------------------------------------------- | ---------------------------------------------------------------------- |
| `account_id`                                                           | *::String*                                                             | :heavy_check_mark:                                                     | The Moov account that receives real-time authorization (RTA) messages. |

### Response

**[T.nilable(Models::Operations::ListRTASigningSecretsResponse)](../../models/operations/listrtasigningsecretsresponse.md)**

### Errors

| Error Type       | Status Code      | Content Type     |
| ---------------- | ---------------- | ---------------- |
| Errors::APIError | 4XX, 5XX         | \*/\*            |

## retire_rta_signing_secret

Retire a secondary signing secret after you stop using it to verify messages, so Moov stops signing with it.

If you do not retire it, Moov retires it when you generate the next secret.

You cannot retire the primary secret. Generate a new one instead.

To access this endpoint using an [access token](https://docs.moov.io/api/authentication/access-tokens/)
you'll need to specify the `/accounts/{accountID}/issued-cards.write` scope.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="retireRTASigningSecret" method="delete" path="/issuing/real-time-authorization/{accountID}/signing-secrets/{signingSecretID}" -->
```ruby
require 'moov_ruby'

Models = ::Moov::Models
s = ::Moov::Client.new(
  security: Models::Components::Security.new(
    username: '',
    password: ''
  )
)
res = s.issuing_transactions.retire_rta_signing_secret(account_id: '<id>', signing_secret_id: '<id>')

if res.status_code == 200
  # handle response
end

```

### Parameters

| Parameter                                                              | Type                                                                   | Required                                                               | Description                                                            |
| ---------------------------------------------------------------------- | ---------------------------------------------------------------------- | ---------------------------------------------------------------------- | ---------------------------------------------------------------------- |
| `account_id`                                                           | *::String*                                                             | :heavy_check_mark:                                                     | The Moov account that receives real-time authorization (RTA) messages. |
| `signing_secret_id`                                                    | *::String*                                                             | :heavy_check_mark:                                                     | N/A                                                                    |

### Response

**[T.nilable(Models::Operations::RetireRTASigningSecretResponse)](../../models/operations/retirertasigningsecretresponse.md)**

### Errors

| Error Type                   | Status Code                  | Content Type                 |
| ---------------------------- | ---------------------------- | ---------------------------- |
| Models::Errors::GenericError | 400, 409                     | application/json             |
| Errors::APIError             | 4XX, 5XX                     | \*/\*                        |

## list_activity

List issued card activity associated with a Moov account.

Activity includes authorizations and settlements in a single list.

To access this endpoint using an [access token](https://docs.moov.io/api/authentication/access-tokens/)
you'll need to specify the `/accounts/{accountID}/issued-cards.read` scope.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="listIssuedCardActivity" method="get" path="/issuing/{accountID}/activity" -->
```ruby
require 'moov_ruby'

Models = ::Moov::Models
s = ::Moov::Client.new(
  security: Models::Components::Security.new(
    username: '',
    password: ''
  )
)

req = Models::Operations::ListIssuedCardActivityRequest.new(
  account_id: '<id>',
  skip: 60,
  count: 20
)
res = s.issuing_transactions.list_activity(request: req)

unless res.issued_card_activities.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                     | Type                                                                                                          | Required                                                                                                      | Description                                                                                                   |
| ------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                     | [Models::Operations::ListIssuedCardActivityRequest](../../models/operations/listissuedcardactivityrequest.md) | :heavy_check_mark:                                                                                            | The request object to use for the request.                                                                    |

### Response

**[T.nilable(Models::Operations::ListIssuedCardActivityResponse)](../../models/operations/listissuedcardactivityresponse.md)**

### Errors

| Error Type       | Status Code      | Content Type     |
| ---------------- | ---------------- | ---------------- |
| Errors::APIError | 4XX, 5XX         | \*/\*            |

## get_activity

Retrieve a single issued card activity associated with a Moov account.

To access this endpoint using an [access token](https://docs.moov.io/api/authentication/access-tokens/)
you'll need to specify the `/accounts/{accountID}/issued-cards.read` scope.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="getIssuedCardActivity" method="get" path="/issuing/{accountID}/activity/{id}" -->
```ruby
require 'moov_ruby'

Models = ::Moov::Models
s = ::Moov::Client.new(
  security: Models::Components::Security.new(
    username: '',
    password: ''
  )
)
res = s.issuing_transactions.get_activity(account_id: '<id>', id: '<id>')

unless res.issued_card_activity.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                          | Type                                                                               | Required                                                                           | Description                                                                        |
| ---------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------- |
| `account_id`                                                                       | *::String*                                                                         | :heavy_check_mark:                                                                 | The Moov business account for which cards have been issued.                        |
| `id`                                                                               | *::String*                                                                         | :heavy_check_mark:                                                                 | The identifier for the activity item, either authorizationID or cardTransactionID. |

### Response

**[T.nilable(Models::Operations::GetIssuedCardActivityResponse)](../../models/operations/getissuedcardactivityresponse.md)**

### Errors

| Error Type       | Status Code      | Content Type     |
| ---------------- | ---------------- | ---------------- |
| Errors::APIError | 4XX, 5XX         | \*/\*            |

## list_authorizations

List issued card authorizations associated with a Moov account.

To access this endpoint using an [access token](https://docs.moov.io/api/authentication/access-tokens/) 
you'll need to specify the `/accounts/{accountID}/issued-cards.read` scope.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="listIssuedCardAuthorizations" method="get" path="/issuing/{accountID}/authorizations" -->
```ruby
require 'moov_ruby'

Models = ::Moov::Models
s = ::Moov::Client.new(
  security: Models::Components::Security.new(
    username: '',
    password: ''
  )
)

req = Models::Operations::ListIssuedCardAuthorizationsRequest.new(
  account_id: '6465d95a-e945-4a49-8983-d74faa135bb4',
  skip: 60,
  count: 20
)
res = s.issuing_transactions.list_authorizations(request: req)

unless res.issued_card_authorizations.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                                 | Type                                                                                                                      | Required                                                                                                                  | Description                                                                                                               |
| ------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                                 | [Models::Operations::ListIssuedCardAuthorizationsRequest](../../models/operations/listissuedcardauthorizationsrequest.md) | :heavy_check_mark:                                                                                                        | The request object to use for the request.                                                                                |

### Response

**[T.nilable(Models::Operations::ListIssuedCardAuthorizationsResponse)](../../models/operations/listissuedcardauthorizationsresponse.md)**

### Errors

| Error Type       | Status Code      | Content Type     |
| ---------------- | ---------------- | ---------------- |
| Errors::APIError | 4XX, 5XX         | \*/\*            |

## get_authorization

Retrieves details of an authorization associated with a specific Moov account.

To access this endpoint using an [access token](https://docs.moov.io/api/authentication/access-tokens/) 
you'll need to specify the `/accounts/{accountID}/issued-cards.read` scope.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="getIssuedCardAuthorization" method="get" path="/issuing/{accountID}/authorizations/{authorizationID}" -->
```ruby
require 'moov_ruby'

Models = ::Moov::Models
s = ::Moov::Client.new(
  security: Models::Components::Security.new(
    username: '',
    password: ''
  )
)
res = s.issuing_transactions.get_authorization(account_id: '0ccac2cc-6692-44a9-b0d1-35a1892c2db2', authorization_id: 'd9ee8dde-b1eb-492f-bea1-d8e09bccbc52')

unless res.issued_card_authorization.nil?
  # handle response
end

```

### Parameters

| Parameter                                                   | Type                                                        | Required                                                    | Description                                                 |
| ----------------------------------------------------------- | ----------------------------------------------------------- | ----------------------------------------------------------- | ----------------------------------------------------------- |
| `account_id`                                                | *::String*                                                  | :heavy_check_mark:                                          | The Moov business account for which cards have been issued. |
| `authorization_id`                                          | *::String*                                                  | :heavy_check_mark:                                          | N/A                                                         |

### Response

**[T.nilable(Models::Operations::GetIssuedCardAuthorizationResponse)](../../models/operations/getissuedcardauthorizationresponse.md)**

### Errors

| Error Type       | Status Code      | Content Type     |
| ---------------- | ---------------- | ---------------- |
| Errors::APIError | 4XX, 5XX         | \*/\*            |

## list_authorization_events

List card network and Moov platform events that affect the authorization and its hold on a wallet balance.

To access this endpoint using an [access token](https://docs.moov.io/api/authentication/access-tokens/) 
you'll need to specify the `/accounts/{accountID}/issued-cards.read` scope.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="listIssuedCardAuthorizationEvents" method="get" path="/issuing/{accountID}/authorizations/{authorizationID}/events" -->
```ruby
require 'moov_ruby'

Models = ::Moov::Models
s = ::Moov::Client.new(
  security: Models::Components::Security.new(
    username: '',
    password: ''
  )
)
res = s.issuing_transactions.list_authorization_events(account_id: 'f30f8cb3-64d8-4a5f-a427-965317fa559a', authorization_id: 'e6a0946d-f3d8-451e-9b1c-5bc346a95dd6', skip: 60, count: 20)

unless res.issued_card_authorization_events.nil?
  # handle response
end

```

### Parameters

| Parameter                                                   | Type                                                        | Required                                                    | Description                                                 | Example                                                     |
| ----------------------------------------------------------- | ----------------------------------------------------------- | ----------------------------------------------------------- | ----------------------------------------------------------- | ----------------------------------------------------------- |
| `account_id`                                                | *::String*                                                  | :heavy_check_mark:                                          | The Moov business account for which cards have been issued. |                                                             |
| `authorization_id`                                          | *::String*                                                  | :heavy_check_mark:                                          | N/A                                                         |                                                             |
| `skip`                                                      | *T.nilable(::Integer)*                                      | :heavy_minus_sign:                                          | N/A                                                         | 60                                                          |
| `count`                                                     | *T.nilable(::Integer)*                                      | :heavy_minus_sign:                                          | Page size. When omitted, the server defaults to `200`.      | 20                                                          |

### Response

**[T.nilable(Models::Operations::ListIssuedCardAuthorizationEventsResponse)](../../models/operations/listissuedcardauthorizationeventsresponse.md)**

### Errors

| Error Type       | Status Code      | Content Type     |
| ---------------- | ---------------- | ---------------- |
| Errors::APIError | 4XX, 5XX         | \*/\*            |

## list

List issued card transactions associated with a Moov account.

To access this endpoint using an [access token](https://docs.moov.io/api/authentication/access-tokens/) 
you'll need to specify the `/accounts/{accountID}/issued-cards.read` scope.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="listIssuedCardTransactions" method="get" path="/issuing/{accountID}/card-transactions" -->
```ruby
require 'moov_ruby'

Models = ::Moov::Models
s = ::Moov::Client.new(
  security: Models::Components::Security.new(
    username: '',
    password: ''
  )
)

req = Models::Operations::ListIssuedCardTransactionsRequest.new(
  account_id: '4efcb497-f915-4b6e-b973-e5e5bcc1fd34',
  skip: 60,
  count: 20
)
res = s.issuing_transactions.list(request: req)

unless res.issued_card_transactions.nil?
  # handle response
end

```

### Parameters

| Parameter                                                                                                             | Type                                                                                                                  | Required                                                                                                              | Description                                                                                                           |
| --------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------- |
| `request`                                                                                                             | [Models::Operations::ListIssuedCardTransactionsRequest](../../models/operations/listissuedcardtransactionsrequest.md) | :heavy_check_mark:                                                                                                    | The request object to use for the request.                                                                            |

### Response

**[T.nilable(Models::Operations::ListIssuedCardTransactionsResponse)](../../models/operations/listissuedcardtransactionsresponse.md)**

### Errors

| Error Type       | Status Code      | Content Type     |
| ---------------- | ---------------- | ---------------- |
| Errors::APIError | 4XX, 5XX         | \*/\*            |

## get

Retrieves details of an issued card transaction associated with a specific Moov account.

To access this endpoint using an [access token](https://docs.moov.io/api/authentication/access-tokens/) 
you'll need to specify the `/accounts/{accountID}/issued-cards.read` scope.

### Example Usage

<!-- UsageSnippet language="ruby" operationID="getIssuedCardTransaction" method="get" path="/issuing/{accountID}/card-transactions/{cardTransactionID}" -->
```ruby
require 'moov_ruby'

Models = ::Moov::Models
s = ::Moov::Client.new(
  security: Models::Components::Security.new(
    username: '',
    password: ''
  )
)
res = s.issuing_transactions.get(account_id: 'b2b6e23c-a5aa-46a9-adb7-d12876e47288', card_transaction_id: 'd5a1aab9-eb96-409a-ab95-88ac99cf00a5')

unless res.issued_card_transaction.nil?
  # handle response
end

```

### Parameters

| Parameter                                                   | Type                                                        | Required                                                    | Description                                                 |
| ----------------------------------------------------------- | ----------------------------------------------------------- | ----------------------------------------------------------- | ----------------------------------------------------------- |
| `account_id`                                                | *::String*                                                  | :heavy_check_mark:                                          | The Moov business account for which cards have been issued. |
| `card_transaction_id`                                       | *::String*                                                  | :heavy_check_mark:                                          | N/A                                                         |

### Response

**[T.nilable(Models::Operations::GetIssuedCardTransactionResponse)](../../models/operations/getissuedcardtransactionresponse.md)**

### Errors

| Error Type       | Status Code      | Content Type     |
| ---------------- | ---------------- | ---------------- |
| Errors::APIError | 4XX, 5XX         | \*/\*            |
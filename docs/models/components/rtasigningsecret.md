# RTASigningSecret

A secret Moov uses to sign real-time authorization messages (`X-Moov-Signature`).

Moov signs each message with the `primary` secret and, when one exists, the `secondary` secret, one signature for each.

A message is valid if any signature matches a non-retired secret you have, so you can deploy a new secret at any time after you generate it.


## Fields

| Field                                                                                       | Type                                                                                        | Required                                                                                    | Description                                                                                 |
| ------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------- |
| `signing_secret_id`                                                                         | *::String*                                                                                  | :heavy_check_mark:                                                                          | N/A                                                                                         |
| `status`                                                                                    | [Models::Components::RTASigningSecretStatus](../../models/shared/rtasigningsecretstatus.md) | :heavy_check_mark:                                                                          | Where a signing secret is in its rotation.                                                  |
| `created_on`                                                                                | [DateTime](https://ruby-doc.org/stdlib-2.6.1/libdoc/date/rdoc/DateTime.html)                | :heavy_check_mark:                                                                          | N/A                                                                                         |
| `retired_on`                                                                                | [DateTime](https://ruby-doc.org/stdlib-2.6.1/libdoc/date/rdoc/DateTime.html)                | :heavy_minus_sign:                                                                          | N/A                                                                                         |
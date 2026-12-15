# CreateRTAFallback

Fallback settings for a new configuration. Unset settings use Moov's defaults.


## Fields

| Field                                                                                        | Type                                                                                         | Required                                                                                     | Description                                                                                  |
| -------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------- |
| `timeout`                                                                                    | [T.nilable(Models::Components::RTAFallbackAction)](../../models/shared/rtafallbackaction.md) | :heavy_minus_sign:                                                                           | The result Moov sends to the card network when a fallback applies.                           |
| `invalid`                                                                                    | [T.nilable(Models::Components::RTAFallbackAction)](../../models/shared/rtafallbackaction.md) | :heavy_minus_sign:                                                                           | The result Moov sends to the card network when a fallback applies.                           |
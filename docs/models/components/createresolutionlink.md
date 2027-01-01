# CreateResolutionLink

Request body for creating a resolution link.


## Fields

| Field                                                                                                        | Type                                                                                                         | Required                                                                                                     | Description                                                                                                  |
| ------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------ |
| `recipient`                                                                                                  | [Models::Components::ResolutionLinkRecipient](../../models/shared/resolutionlinkrecipient.md)                | :heavy_check_mark:                                                                                           | Contact information for the recipient of a resolution link. Provide either `email` or `phone`, but not both. |
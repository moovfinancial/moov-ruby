# GovernmentID

A government ID, such as an SSN or ITIN.


## Fields

| Field                                                                                      | Type                                                                                       | Required                                                                                   | Description                                                                                |
| ------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------ | ------------------------------------------------------------------------------------------ |
| `ssn`                                                                                      | [T.nilable(Models::Components::GovernmentIDSsn)](../../models/shared/governmentidssn.md)   | :heavy_minus_sign:                                                                         | Social security number.                                                                    |
| `itin`                                                                                     | [T.nilable(Models::Components::GovernmentIDItin)](../../models/shared/governmentiditin.md) | :heavy_minus_sign:                                                                         | Individual taxpayer identification number.                                                 |
# onesignal-api

Use this package when a program calls OneSignal's API: push notifications, email, SMS, users, segments, templates, journeys and in-app messages.

Class: composition.

This package is independent of OneSignal: it is not made, endorsed or supported by OneSignal.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year. The description in `Tests/Fixtures/openapi.yaml` is OneSignal's, under the MIT licence beside it.

## Install

- `.package(url: "https://github.com/rule-interfaces/onesignal-api", branch: "main")`
- `.product(name: "OneSignal", package: "onesignal-api")`
- `.product(name: "OneSignal HTTP Client", package: "onesignal-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "OneSignal Test Support", package: "onesignal-api")`

## Products

- `OneSignal` (library): the contracts, types and routes of the 67 operations
- `OneSignal HTTP Client` (library): the origin and the key header over http-client
- `OneSignal Test Support` (library): the laws and a served implementation

## Traits

- `HTTPClient`

## Keys

`OneSignal.client(token:over:)` sends the key as `Authorization: Key <key>`. Operations on an app take that app's REST API key; operations on apps, API keys and audit logs take an organization API key.

## Description

`Sources/OneSignal/Generated` and `Sources/OneSignal Types/Generated` are written from `Tests/Fixtures/openapi.yaml`, version 5.21.0, taken from [onesignal-go-api at 4ba6d1e](https://github.com/OneSignal/onesignal-go-api/blob/4ba6d1e6d57a03bd0b51b04844f0c90c265e3c60/api/openapi.yaml). What the description gets wrong is corrected in `Tests/Fixtures/profile.json`. To write it again:

```
swift run --traits Generator "OneSignal Generator" generate --description Tests/Fixtures/openapi.yaml
swift run --traits Generator "OneSignal Generator" coverage --description Tests/Fixtures/openapi.yaml
```

# google-pubsub

An unofficial interface for the Google API. Not affiliated with Google.

The whole Google Cloud Pub/Sub API: topics, subscriptions, snapshots and schemas, as one typed interface.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/google-pubsub", branch: "main")`
- `.product(name: "Google Pubsub", package: "google-pubsub")`
- `.product(name: "Google Pubsub HTTP Client", package: "google-pubsub")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Google Pubsub Test Support", package: "google-pubsub")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Lazy` here has the same name as the one of guillermomuntaner/Burritos; to use both, write:

`.product(name: "Burritos", package: "Burritos", moduleAliases: ["Lazy": "BurritosLazy"])`

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Google Pubsub` (library)
- `Google Pubsub HTTP Client` (library)
- `Google Pubsub Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Operations

### `GooglePubsubContracts.API.Projects.Schemas`

- `commit(projectId:schemaId:_:)`: `POST /{projectId}`
- `deleteRevision(projectId:schemaId:_:)`: `DELETE /{projectId}`
- `getIamPolicy(projectId:schemaId:_:)`: `GET /{projectId}`
- `listRevisions(projectId:schemaId:_:)`: `GET /{projectId}`
- `rollback(projectId:schemaId:_:)`: `POST /{projectId}`
- `setIamPolicy(projectId:schemaId:_:)`: `POST /{projectId}`
- `testIamPermissions(projectId:schemaId:_:)`: `POST /{projectId}`
- `list(projectId:_:)`: `GET /`
- `create(projectId:_:_:)`: `POST /`
- `get(projectId:schemaId:_:)`: `GET /`
- `delete(projectId:schemaId:)`: `DELETE /`
- `validate(projectId:_:)`: `POST /`
- `validateMessage(projectId:_:)`: `POST /`

### `GooglePubsubContracts.API.Projects.Snapshots`

- `getIamPolicy(projectId:snapshotId:_:)`: `GET /{projectId}`
- `setIamPolicy(projectId:snapshotId:_:)`: `POST /{projectId}`
- `testIamPermissions(projectId:snapshotId:_:)`: `POST /{projectId}`
- `get(projectId:snapshotId:)`: `GET /`
- `create(projectId:snapshotId:_:)`: `PUT /`
- `update(projectId:snapshotId:_:)`: `PATCH /`
- `delete(projectId:snapshotId:)`: `DELETE /`
- `list(projectId:_:)`: `GET /`

### `GooglePubsubContracts.API.Projects.Subscriptions`

- `acknowledge(projectId:subscriptionId:_:)`: `POST /{projectId}`
- `detach(projectId:subscriptionId:)`: `POST /{projectId}`
- `getIamPolicy(projectId:subscriptionId:_:)`: `GET /{projectId}`
- `modifyAckDeadline(projectId:subscriptionId:_:)`: `POST /{projectId}`
- `modifyPushConfig(projectId:subscriptionId:_:)`: `POST /{projectId}`
- `pull(projectId:subscriptionId:_:)`: `POST /{projectId}`
- `seek(projectId:subscriptionId:_:)`: `POST /{projectId}`
- `setIamPolicy(projectId:subscriptionId:_:)`: `POST /{projectId}`
- `testIamPermissions(projectId:subscriptionId:_:)`: `POST /{projectId}`
- `get(projectId:subscriptionId:)`: `GET /`
- `create(projectId:subscriptionId:_:)`: `PUT /`
- `update(projectId:subscriptionId:_:)`: `PATCH /`
- `delete(projectId:subscriptionId:)`: `DELETE /`
- `list(projectId:_:)`: `GET /`

### `GooglePubsubContracts.API.Projects.Topics`

- `getIamPolicy(projectId:topicId:_:)`: `GET /{projectId}`
- `publish(projectId:topicId:_:)`: `POST /{projectId}`
- `setIamPolicy(projectId:topicId:_:)`: `POST /{projectId}`
- `testIamPermissions(projectId:topicId:_:)`: `POST /{projectId}`
- `get(projectId:topicId:)`: `GET /`
- `create(projectId:topicId:_:)`: `PUT /`
- `update(projectId:topicId:_:)`: `PATCH /`
- `delete(projectId:topicId:)`: `DELETE /`
- `list(projectId:_:)`: `GET /`

### `GooglePubsubContracts.API.Projects.Topics.Snapshots`

- `list(projectId:topicId:_:)`: `GET /`

### `GooglePubsubContracts.API.Projects.Topics.Subscriptions`

- `list(projectId:topicId:_:)`: `GET /`

## Laws

- `Google.Pubsub.API.Laws.reads(_:)`

## Left out

- Streaming pull (`StreamingPull`): Google offers it over gRPC alone, and its description of the REST API does not hold it.
- `PublishOperation` and `PubsubClientTelemetry`: the description declares these messages, and no operation takes or gives them.
- Signing in: the client takes an access token, and [google-identity](https://github.com/rule-interfaces/google-identity) gives one. A server signs in with the key file of a service account, through the product `Google Identity Service` (trait `Service`); `http` is an `HTTP.Client`, and the session asks for a new token before the old one ends, so ask it for `access()` before each use:

  ```swift
  let account = try Google.Identity.Service.Account(file: file)
  let session = Google.Identity.Service.Session(
      account,
      scope: "https://www.googleapis.com/auth/pubsub",
      over: Google.Identity.Tokens(over: Google.Identity.client(over: http)),
      clock: Clock.Wall { Time.Instant.realtime() }
  )
  let pubsub = Google.Pubsub.API(over: try Google.Pubsub.client(access: try await session.access(), over: http))
  ```

  A program that runs at Google needs no key: `Google.Identity.Service.Session(over: Google.Identity.Metadata(over: Google.Identity.client(over: http)), clock: clock)`.

## Notice

This package is independent of Google: it is not made, checked or endorsed by the company.

The files in the `Generated` folders are written by [rule-codes/openapi](https://github.com/rule-codes/openapi) from `Tests/Fixtures/openapi.json`, which [rule-codes/google-discovery](https://github.com/rule-codes/google-discovery) makes from Google's own description of the API. That description, `Tests/Fixtures/discovery.json`, is [`discoveries/pubsub.v1.json`](https://github.com/googleapis/discovery-artifact-manager/blob/74974bffca749de796f2156a42beba36873053a6/discoveries/pubsub.v1.json) of googleapis/discovery-artifact-manager, revision 20261110, unchanged. It keeps its own licence, Apache 2.0 (`Tests/Fixtures/LICENSE`); the AGPL and the commercial licence cover only what we add.

`swift run --traits Generator "Google Pubsub Generator" generate` writes the files again, and `coverage` in its place lists what is missing.

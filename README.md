# google-pubsub

An unofficial interface for the Google API. Not affiliated with or endorsed by Google.

The whole Google Cloud Pub/Sub API: topics, subscriptions, snapshots and schemas, as one typed interface.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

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

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Start

The client takes an access token, and [google-identity](https://github.com/rule-interfaces/google-identity) gives one. A server signs in with the key file of a service account, through the product `Google Identity Service` (trait `Service`); `http` is an `HTTP.Client`, and the session asks for a new token before the old one ends, so ask it for `access()` before each use:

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

`swift run --traits Generator "Google Pubsub Generator" generate` writes the files in the `Generated` folders again, and `coverage` in its place lists what is missing.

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

## Interface

### Google_Pubsub

- `Google.Pubsub.API` (typealias)
- `Google.Pubsub.Path` (struct)
- `Google.Pubsub.Path.Project` (struct)
- `Google.Pubsub.Path.Project.Schema` (struct)
- `Google.Pubsub.Path.Project.Schemas` (struct)
- `Google.Pubsub.Path.Project.Snapshot` (struct)
- `Google.Pubsub.Path.Project.Snapshots` (struct)
- `Google.Pubsub.Path.Project.Subscription` (struct)
- `Google.Pubsub.Path.Project.Subscriptions` (struct)
- `Google.Pubsub.Path.Project.Topic` (struct)
- `Google.Pubsub.Path.Project.Topic.Snapshots` (struct)
- `Google.Pubsub.Path.Project.Topic.Subscriptions` (struct)
- `Google.Pubsub.Path.Project.Topics` (struct)
- `Google.Pubsub.Path.Projects` (struct)
- `GooglePubsubContracts` (enum)
- `GooglePubsubContracts.API` (struct)
- `GooglePubsubContracts.API.Interface` (protocol)
- `GooglePubsubContracts.API.Projects` (struct)
- `GooglePubsubContracts.API.Projects.Interface` (protocol)
- `GooglePubsubContracts.API.Projects.Schemas` (struct)
- `GooglePubsubContracts.API.Projects.Schemas.Interface` (protocol)
- `GooglePubsubContracts.API.Projects.Schemas.Request` (enum)
- `GooglePubsubContracts.API.Projects.Schemas.Request.Commit` (struct)
- `GooglePubsubContracts.API.Projects.Schemas.Request.Create` (struct)
- `GooglePubsubContracts.API.Projects.Schemas.Request.Create.TypeValue` (enum)
- `GooglePubsubContracts.API.Projects.Schemas.Request.CreateQuery` (struct)
- `GooglePubsubContracts.API.Projects.Schemas.Request.DeleteRevisionQuery` (struct)
- `GooglePubsubContracts.API.Projects.Schemas.Request.GetIamPolicyQuery` (struct)
- `GooglePubsubContracts.API.Projects.Schemas.Request.GetQuery` (struct)
- `GooglePubsubContracts.API.Projects.Schemas.Request.GetQuery.View` (enum)
- `GooglePubsubContracts.API.Projects.Schemas.Request.ListQuery` (struct)
- `GooglePubsubContracts.API.Projects.Schemas.Request.ListQuery.View` (enum)
- `GooglePubsubContracts.API.Projects.Schemas.Request.ListRevisionsQuery` (struct)
- `GooglePubsubContracts.API.Projects.Schemas.Request.ListRevisionsQuery.View` (enum)
- `GooglePubsubContracts.API.Projects.Schemas.Request.Rollback` (struct)
- `GooglePubsubContracts.API.Projects.Schemas.Request.SetIamPolicy` (struct)
- `GooglePubsubContracts.API.Projects.Schemas.Request.TestIamPermissions` (struct)
- `GooglePubsubContracts.API.Projects.Schemas.Request.Validate` (struct)
- `GooglePubsubContracts.API.Projects.Schemas.Request.ValidateMessage` (struct)
- `GooglePubsubContracts.API.Projects.Schemas.Request.ValidateMessage.Encoding` (enum)
- `GooglePubsubContracts.API.Projects.Snapshots` (struct)
- `GooglePubsubContracts.API.Projects.Snapshots.Interface` (protocol)
- `GooglePubsubContracts.API.Projects.Snapshots.Request` (enum)
- `GooglePubsubContracts.API.Projects.Snapshots.Request.Create` (struct)
- `GooglePubsubContracts.API.Projects.Snapshots.Request.GetIamPolicyQuery` (struct)
- `GooglePubsubContracts.API.Projects.Snapshots.Request.ListQuery` (struct)
- `GooglePubsubContracts.API.Projects.Snapshots.Request.SetIamPolicy` (struct)
- `GooglePubsubContracts.API.Projects.Snapshots.Request.TestIamPermissions` (struct)
- `GooglePubsubContracts.API.Projects.Snapshots.Request.Update` (struct)
- `GooglePubsubContracts.API.Projects.Subscriptions` (struct)
- `GooglePubsubContracts.API.Projects.Subscriptions.Interface` (protocol)
- `GooglePubsubContracts.API.Projects.Subscriptions.Request` (enum)
- `GooglePubsubContracts.API.Projects.Subscriptions.Request.Acknowledge` (struct)
- `GooglePubsubContracts.API.Projects.Subscriptions.Request.Create` (struct)
- `GooglePubsubContracts.API.Projects.Subscriptions.Request.Create.State` (enum)
- `GooglePubsubContracts.API.Projects.Subscriptions.Request.GetIamPolicyQuery` (struct)
- `GooglePubsubContracts.API.Projects.Subscriptions.Request.ListQuery` (struct)
- `GooglePubsubContracts.API.Projects.Subscriptions.Request.ModifyAckDeadline` (struct)
- `GooglePubsubContracts.API.Projects.Subscriptions.Request.ModifyPushConfig` (struct)
- `GooglePubsubContracts.API.Projects.Subscriptions.Request.Pull` (struct)
- `GooglePubsubContracts.API.Projects.Subscriptions.Request.Seek` (struct)
- `GooglePubsubContracts.API.Projects.Subscriptions.Request.SetIamPolicy` (struct)
- `GooglePubsubContracts.API.Projects.Subscriptions.Request.TestIamPermissions` (struct)
- `GooglePubsubContracts.API.Projects.Subscriptions.Request.Update` (struct)
- `GooglePubsubContracts.API.Projects.Topics` (struct)
- `GooglePubsubContracts.API.Projects.Topics.Interface` (protocol)
- `GooglePubsubContracts.API.Projects.Topics.Request` (enum)
- `GooglePubsubContracts.API.Projects.Topics.Request.Create` (struct)
- `GooglePubsubContracts.API.Projects.Topics.Request.Create.State` (enum)
- `GooglePubsubContracts.API.Projects.Topics.Request.GetIamPolicyQuery` (struct)
- `GooglePubsubContracts.API.Projects.Topics.Request.ListQuery` (struct)
- `GooglePubsubContracts.API.Projects.Topics.Request.Publish` (struct)
- `GooglePubsubContracts.API.Projects.Topics.Request.SetIamPolicy` (struct)
- `GooglePubsubContracts.API.Projects.Topics.Request.TestIamPermissions` (struct)
- `GooglePubsubContracts.API.Projects.Topics.Request.Update` (struct)
- `GooglePubsubContracts.API.Projects.Topics.Snapshots` (struct)
- `GooglePubsubContracts.API.Projects.Topics.Snapshots.Interface` (protocol)
- `GooglePubsubContracts.API.Projects.Topics.Snapshots.Request` (enum)
- `GooglePubsubContracts.API.Projects.Topics.Snapshots.Request.ListQuery` (struct)
- `GooglePubsubContracts.API.Projects.Topics.Subscriptions` (struct)
- `GooglePubsubContracts.API.Projects.Topics.Subscriptions.Interface` (protocol)
- `GooglePubsubContracts.API.Projects.Topics.Subscriptions.Request` (enum)
- `GooglePubsubContracts.API.Projects.Topics.Subscriptions.Request.ListQuery` (struct)

### Google_Pubsub_Test_Support

- `GooglePubsubContracts.API.Laws` (enum)

### Google_Pubsub_Types

- `Google.Pubsub` (enum)
- `Google.Pubsub.AIInference` (struct)
- `Google.Pubsub.AnalyticsHubSubscriptionInfo` (struct)
- `Google.Pubsub.AvroConfig` (struct)
- `Google.Pubsub.AwsKinesis` (struct)
- `Google.Pubsub.AwsKinesis.State` (enum)
- `Google.Pubsub.AwsMsk` (struct)
- `Google.Pubsub.AwsMsk.State` (enum)
- `Google.Pubsub.AzureEventHubs` (struct)
- `Google.Pubsub.AzureEventHubs.State` (enum)
- `Google.Pubsub.BigQueryConfig` (struct)
- `Google.Pubsub.BigQueryConfig.State` (enum)
- `Google.Pubsub.BigtableConfig` (struct)
- `Google.Pubsub.BigtableConfig.State` (enum)
- `Google.Pubsub.Binding` (struct)
- `Google.Pubsub.CloudStorage` (struct)
- `Google.Pubsub.CloudStorage.State` (enum)
- `Google.Pubsub.CloudStorageConfig` (struct)
- `Google.Pubsub.CloudStorageConfig.State` (enum)
- `Google.Pubsub.ColumnFamilyMapping` (struct)
- `Google.Pubsub.CompiledProtoSchema` (struct)
- `Google.Pubsub.Compression` (struct)
- `Google.Pubsub.Compression.CompressionAlgorithm` (enum)
- `Google.Pubsub.Compression.CompressionMode` (enum)
- `Google.Pubsub.ConfluentCloud` (struct)
- `Google.Pubsub.ConfluentCloud.State` (enum)
- `Google.Pubsub.DeadLetterPolicy` (struct)
- `Google.Pubsub.DelimitedKey` (struct)
- `Google.Pubsub.ExpirationPolicy` (struct)
- `Google.Pubsub.Expr` (struct)
- `Google.Pubsub.Failure` (enum)
- `Google.Pubsub.Failure.Explanation` (struct)
- `Google.Pubsub.Failure.Refusal` (struct)
- `Google.Pubsub.Failure.Refusal.Body` (typealias)
- `Google.Pubsub.Failure.Refusal.Buffer` (typealias)
- `Google.Pubsub.Failure.Refusal.Failure` (typealias)
- `Google.Pubsub.Failure.Refusal.Input` (typealias)
- `Google.Pubsub.Failure.Refusal.Output` (typealias)
- `Google.Pubsub.IngestionDataSourceSettings` (struct)
- `Google.Pubsub.JavaScriptUDF` (struct)
- `Google.Pubsub.ListSchemaRevisionsResponse` (struct)
- `Google.Pubsub.ListSchemasResponse` (struct)
- `Google.Pubsub.ListSnapshotsResponse` (struct)
- `Google.Pubsub.ListSubscriptionsResponse` (struct)
- `Google.Pubsub.ListTopicSnapshotsResponse` (struct)
- `Google.Pubsub.ListTopicSubscriptionsResponse` (struct)
- `Google.Pubsub.ListTopicsResponse` (struct)
- `Google.Pubsub.MessageStoragePolicy` (struct)
- `Google.Pubsub.MessageTransform` (struct)
- `Google.Pubsub.NoWrapper` (struct)
- `Google.Pubsub.OidcToken` (struct)
- `Google.Pubsub.PlatformLogsSettings` (struct)
- `Google.Pubsub.PlatformLogsSettings.Severity` (enum)
- `Google.Pubsub.Policy` (struct)
- `Google.Pubsub.PublishResponse` (struct)
- `Google.Pubsub.PubsubMessage` (struct)
- `Google.Pubsub.PullResponse` (struct)
- `Google.Pubsub.PushConfig` (struct)
- `Google.Pubsub.ReceivedMessage` (struct)
- `Google.Pubsub.RetryPolicy` (struct)
- `Google.Pubsub.Schema` (struct)
- `Google.Pubsub.Schema.TypeValue` (enum)
- `Google.Pubsub.SchemaSettings` (struct)
- `Google.Pubsub.SchemaSettings.Encoding` (enum)
- `Google.Pubsub.Snapshot` (struct)
- `Google.Pubsub.Subscription` (struct)
- `Google.Pubsub.Subscription.State` (enum)
- `Google.Pubsub.TestIamPermissionsResponse` (struct)
- `Google.Pubsub.TextFormat` (struct)
- `Google.Pubsub.Topic` (struct)
- `Google.Pubsub.Topic.State` (enum)
- `Google.Pubsub.UnstructuredInference` (struct)

## Operations

### `GooglePubsubContracts.API.Projects.Schemas`

- `commit(projectId:schemaId:_:)`: `POST /v1/projects/{projectId}/schemas/{schemaId}:commit`
- `deleteRevision(projectId:schemaId:_:)`: `DELETE /v1/projects/{projectId}/schemas/{schemaId}:deleteRevision`
- `getIamPolicy(projectId:schemaId:_:)`: `GET /v1/projects/{projectId}/schemas/{schemaId}:getIamPolicy`
- `listRevisions(projectId:schemaId:_:)`: `GET /v1/projects/{projectId}/schemas/{schemaId}:listRevisions`
- `rollback(projectId:schemaId:_:)`: `POST /v1/projects/{projectId}/schemas/{schemaId}:rollback`
- `setIamPolicy(projectId:schemaId:_:)`: `POST /v1/projects/{projectId}/schemas/{schemaId}:setIamPolicy`
- `testIamPermissions(projectId:schemaId:_:)`: `POST /v1/projects/{projectId}/schemas/{schemaId}:testIamPermissions`
- `list(projectId:_:)`: `GET /v1/projects/{projectId}/schemas`
- `create(projectId:_:_:)`: `POST /v1/projects/{projectId}/schemas`
- `get(projectId:schemaId:_:)`: `GET /v1/projects/{projectId}/schemas/{schemaId}`
- `delete(projectId:schemaId:)`: `DELETE /v1/projects/{projectId}/schemas/{schemaId}`
- `validate(projectId:_:)`: `POST /v1/projects/{projectId}/schemas:validate`
- `validateMessage(projectId:_:)`: `POST /v1/projects/{projectId}/schemas:validateMessage`

### `GooglePubsubContracts.API.Projects.Snapshots`

- `getIamPolicy(projectId:snapshotId:_:)`: `GET /v1/projects/{projectId}/snapshots/{snapshotId}:getIamPolicy`
- `setIamPolicy(projectId:snapshotId:_:)`: `POST /v1/projects/{projectId}/snapshots/{snapshotId}:setIamPolicy`
- `testIamPermissions(projectId:snapshotId:_:)`: `POST /v1/projects/{projectId}/snapshots/{snapshotId}:testIamPermissions`
- `get(projectId:snapshotId:)`: `GET /v1/projects/{projectId}/snapshots/{snapshotId}`
- `create(projectId:snapshotId:_:)`: `PUT /v1/projects/{projectId}/snapshots/{snapshotId}`
- `update(projectId:snapshotId:_:)`: `PATCH /v1/projects/{projectId}/snapshots/{snapshotId}`
- `delete(projectId:snapshotId:)`: `DELETE /v1/projects/{projectId}/snapshots/{snapshotId}`
- `list(projectId:_:)`: `GET /v1/projects/{projectId}/snapshots`

### `GooglePubsubContracts.API.Projects.Subscriptions`

- `acknowledge(projectId:subscriptionId:_:)`: `POST /v1/projects/{projectId}/subscriptions/{subscriptionId}:acknowledge`
- `detach(projectId:subscriptionId:)`: `POST /v1/projects/{projectId}/subscriptions/{subscriptionId}:detach`
- `getIamPolicy(projectId:subscriptionId:_:)`: `GET /v1/projects/{projectId}/subscriptions/{subscriptionId}:getIamPolicy`
- `modifyAckDeadline(projectId:subscriptionId:_:)`: `POST /v1/projects/{projectId}/subscriptions/{subscriptionId}:modifyAckDeadline`
- `modifyPushConfig(projectId:subscriptionId:_:)`: `POST /v1/projects/{projectId}/subscriptions/{subscriptionId}:modifyPushConfig`
- `pull(projectId:subscriptionId:_:)`: `POST /v1/projects/{projectId}/subscriptions/{subscriptionId}:pull`
- `seek(projectId:subscriptionId:_:)`: `POST /v1/projects/{projectId}/subscriptions/{subscriptionId}:seek`
- `setIamPolicy(projectId:subscriptionId:_:)`: `POST /v1/projects/{projectId}/subscriptions/{subscriptionId}:setIamPolicy`
- `testIamPermissions(projectId:subscriptionId:_:)`: `POST /v1/projects/{projectId}/subscriptions/{subscriptionId}:testIamPermissions`
- `get(projectId:subscriptionId:)`: `GET /v1/projects/{projectId}/subscriptions/{subscriptionId}`
- `create(projectId:subscriptionId:_:)`: `PUT /v1/projects/{projectId}/subscriptions/{subscriptionId}`
- `update(projectId:subscriptionId:_:)`: `PATCH /v1/projects/{projectId}/subscriptions/{subscriptionId}`
- `delete(projectId:subscriptionId:)`: `DELETE /v1/projects/{projectId}/subscriptions/{subscriptionId}`
- `list(projectId:_:)`: `GET /v1/projects/{projectId}/subscriptions`

### `GooglePubsubContracts.API.Projects.Topics`

- `getIamPolicy(projectId:topicId:_:)`: `GET /v1/projects/{projectId}/topics/{topicId}:getIamPolicy`
- `publish(projectId:topicId:_:)`: `POST /v1/projects/{projectId}/topics/{topicId}:publish`
- `setIamPolicy(projectId:topicId:_:)`: `POST /v1/projects/{projectId}/topics/{topicId}:setIamPolicy`
- `testIamPermissions(projectId:topicId:_:)`: `POST /v1/projects/{projectId}/topics/{topicId}:testIamPermissions`
- `get(projectId:topicId:)`: `GET /v1/projects/{projectId}/topics/{topicId}`
- `create(projectId:topicId:_:)`: `PUT /v1/projects/{projectId}/topics/{topicId}`
- `update(projectId:topicId:_:)`: `PATCH /v1/projects/{projectId}/topics/{topicId}`
- `delete(projectId:topicId:)`: `DELETE /v1/projects/{projectId}/topics/{topicId}`
- `list(projectId:_:)`: `GET /v1/projects/{projectId}/topics`

### `GooglePubsubContracts.API.Projects.Topics.Snapshots`

- `list(projectId:topicId:_:)`: `GET /v1/projects/{projectId}/topics/{topicId}/snapshots`

### `GooglePubsubContracts.API.Projects.Topics.Subscriptions`

- `list(projectId:topicId:_:)`: `GET /v1/projects/{projectId}/topics/{topicId}/subscriptions`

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

The files in the `Generated` folders are written by [rule-codes/openapi](https://github.com/rule-codes/openapi) from `Tests/Fixtures/openapi.json`, which [rule-codes/google-discovery](https://github.com/rule-codes/google-discovery) makes from Google's own description of the API. That description, `Tests/Fixtures/discovery.json`, is [`discoveries/pubsub.v1.json`](https://github.com/googleapis/discovery-artifact-manager/blob/master/discoveries/pubsub.v1.json) of googleapis/discovery-artifact-manager, unchanged by us. The weekly update copies it again, so the history of the file says when its copy was made. It keeps its own licence, Apache 2.0 (`Tests/Fixtures/LICENSE`); the AGPL and the commercial licence cover only what we add.

`swift run --traits Generator "Google Pubsub Generator" generate` writes the files again, and `coverage` in its place lists what is missing.

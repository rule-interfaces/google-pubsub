public import Coder
public import Google_Protocol_Buffers
public import Google_Pubsub_Types
public import IETF_RFC_3339
public import JSON

extension Google.Pubsub.Path.Project {
    public struct Subscription: Sendable {
        package let contract: GooglePubsubContracts.API
        package let projectId: String
        package let subscriptionId: String
    }
}

extension Google.Pubsub.Path.Project {
    public func subscription(_ subscriptionId: String) -> Google.Pubsub.Path.Project.Subscription { .init(contract: contract, projectId: projectId, subscriptionId: subscriptionId) }
}

extension Google.Pubsub.Path.Project.Subscription {
    public func acknowledge(ackIds: [String]) async throws(Google.Pubsub.Failure) {
        try await self.contract.projects.subscriptions.acknowledge(
            projectId: self.projectId,
            subscriptionId: self.subscriptionId,
            GooglePubsubContracts.API.Projects.Subscriptions.Request.Acknowledge(ackIds: ackIds)
        )
    }

    public func get(fields: String? = nil) async throws(Google.Pubsub.Failure) -> Google.Pubsub.Subscription {
        try await self.contract.projects.subscriptions.get(
            projectId: self.projectId,
            subscriptionId: self.subscriptionId,
            GooglePubsubContracts.API.Projects.Subscriptions.Request.GetQuery(fields: fields)
        )
    }

    public func create(
        fields: String? = nil,
        ackDeadlineSeconds: Int32? = nil,
        analyticsHubSubscriptionInfo: Google.Pubsub.AnalyticsHubSubscriptionInfo? = nil,
        bigqueryConfig: Google.Pubsub.BigQueryConfig? = nil,
        bigtableConfig: Google.Pubsub.BigtableConfig? = nil,
        cloudStorageConfig: Google.Pubsub.CloudStorageConfig? = nil,
        deadLetterPolicy: Google.Pubsub.DeadLetterPolicy? = nil,
        detached: Bool? = nil,
        enableExactlyOnceDelivery: Bool? = nil,
        enableMessageOrdering: Bool? = nil,
        expirationPolicy: Google.Pubsub.ExpirationPolicy? = nil,
        filter: String? = nil,
        labels: [String: String]? = nil,
        messageRetentionDuration: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
        messageTransforms: [Google.Pubsub.MessageTransform]? = nil,
        name: String? = nil,
        pushConfig: Google.Pubsub.PushConfig? = nil,
        retainAckedMessages: Bool? = nil,
        retryPolicy: Google.Pubsub.RetryPolicy? = nil,
        state: GooglePubsubContracts.API.Projects.Subscriptions.Request.Create.State? = nil,
        tags: [String: String]? = nil,
        topic: String? = nil,
        topicMessageRetentionDuration: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil
    ) async throws(Google.Pubsub.Failure) -> Google.Pubsub.Subscription {
        try await self.contract.projects.subscriptions.create(
            projectId: self.projectId,
            subscriptionId: self.subscriptionId,
            GooglePubsubContracts.API.Projects.Subscriptions.Request.CreateQuery(fields: fields),
            GooglePubsubContracts.API.Projects.Subscriptions.Request.Create(
                ackDeadlineSeconds: ackDeadlineSeconds,
                analyticsHubSubscriptionInfo: analyticsHubSubscriptionInfo,
                bigqueryConfig: bigqueryConfig,
                bigtableConfig: bigtableConfig,
                cloudStorageConfig: cloudStorageConfig,
                deadLetterPolicy: deadLetterPolicy,
                detached: detached,
                enableExactlyOnceDelivery: enableExactlyOnceDelivery,
                enableMessageOrdering: enableMessageOrdering,
                expirationPolicy: expirationPolicy,
                filter: filter,
                labels: labels,
                messageRetentionDuration: messageRetentionDuration,
                messageTransforms: messageTransforms,
                name: name,
                pushConfig: pushConfig,
                retainAckedMessages: retainAckedMessages,
                retryPolicy: retryPolicy,
                state: state,
                tags: tags,
                topic: topic,
                topicMessageRetentionDuration: topicMessageRetentionDuration
            )
        )
    }

    public func update(
        subscription: Google.Pubsub.Subscription,
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>,
        fields: String? = nil
    ) async throws(Google.Pubsub.Failure) -> Google.Pubsub.Subscription {
        try await self.contract.projects.subscriptions.update(
            projectId: self.projectId,
            subscriptionId: self.subscriptionId,
            GooglePubsubContracts.API.Projects.Subscriptions.Request.UpdateQuery(fields: fields),
            GooglePubsubContracts.API.Projects.Subscriptions.Request.Update(subscription: subscription, updateMask: updateMask)
        )
    }

    public func delete() async throws(Google.Pubsub.Failure) { try await self.contract.projects.subscriptions.delete(projectId: self.projectId, subscriptionId: self.subscriptionId) }

    public func detach(fields: String? = nil) async throws(Google.Pubsub.Failure) -> JSON {
        try await self.contract.projects.subscriptions.detach(
            projectId: self.projectId,
            subscriptionId: self.subscriptionId,
            GooglePubsubContracts.API.Projects.Subscriptions.Request.DetachQuery(fields: fields)
        )
    }

    public func getIamPolicy(optionsRequestedPolicyVersion: Int32? = nil, fields: String? = nil) async throws(Google.Pubsub.Failure) -> Google.Pubsub.Policy {
        try await self.contract.projects.subscriptions.getIamPolicy(
            projectId: self.projectId,
            subscriptionId: self.subscriptionId,
            GooglePubsubContracts.API.Projects.Subscriptions.Request.GetIamPolicyQuery(optionsRequestedPolicyVersion: optionsRequestedPolicyVersion, fields: fields)
        )
    }

    public func modifyAckDeadline(ackDeadlineSeconds: Int32, ackIds: [String]) async throws(Google.Pubsub.Failure) {
        try await self.contract.projects.subscriptions.modifyAckDeadline(
            projectId: self.projectId,
            subscriptionId: self.subscriptionId,
            GooglePubsubContracts.API.Projects.Subscriptions.Request.ModifyAckDeadline(ackDeadlineSeconds: ackDeadlineSeconds, ackIds: ackIds)
        )
    }

    public func modifyPushConfig(pushConfig: Google.Pubsub.PushConfig) async throws(Google.Pubsub.Failure) {
        try await self.contract.projects.subscriptions.modifyPushConfig(
            projectId: self.projectId,
            subscriptionId: self.subscriptionId,
            GooglePubsubContracts.API.Projects.Subscriptions.Request.ModifyPushConfig(pushConfig: pushConfig)
        )
    }

    public func pull(maxMessages: Int32, fields: String? = nil, returnImmediately: Bool? = nil) async throws(Google.Pubsub.Failure) -> Google.Pubsub.PullResponse {
        try await self.contract.projects.subscriptions.pull(
            projectId: self.projectId,
            subscriptionId: self.subscriptionId,
            GooglePubsubContracts.API.Projects.Subscriptions.Request.PullQuery(fields: fields),
            GooglePubsubContracts.API.Projects.Subscriptions.Request.Pull(maxMessages: maxMessages, returnImmediately: returnImmediately)
        )
    }

    public func seek(fields: String? = nil, snapshot: String? = nil, time: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) async throws(Google.Pubsub.Failure) -> JSON {
        try await self.contract.projects.subscriptions.seek(
            projectId: self.projectId,
            subscriptionId: self.subscriptionId,
            GooglePubsubContracts.API.Projects.Subscriptions.Request.SeekQuery(fields: fields),
            GooglePubsubContracts.API.Projects.Subscriptions.Request.Seek(snapshot: snapshot, time: time)
        )
    }

    public func setIamPolicy(policy: Google.Pubsub.Policy, fields: String? = nil) async throws(Google.Pubsub.Failure) -> Google.Pubsub.Policy {
        try await self.contract.projects.subscriptions.setIamPolicy(
            projectId: self.projectId,
            subscriptionId: self.subscriptionId,
            GooglePubsubContracts.API.Projects.Subscriptions.Request.SetIamPolicyQuery(fields: fields),
            GooglePubsubContracts.API.Projects.Subscriptions.Request.SetIamPolicy(policy: policy)
        )
    }

    public func testIamPermissions(fields: String? = nil, permissions: [String]? = nil) async throws(Google.Pubsub.Failure) -> Google.Pubsub.TestIamPermissionsResponse {
        try await self.contract.projects.subscriptions.testIamPermissions(
            projectId: self.projectId,
            subscriptionId: self.subscriptionId,
            GooglePubsubContracts.API.Projects.Subscriptions.Request.TestIamPermissionsQuery(fields: fields),
            GooglePubsubContracts.API.Projects.Subscriptions.Request.TestIamPermissions(permissions: permissions)
        )
    }
}

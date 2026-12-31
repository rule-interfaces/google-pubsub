public import Coder
public import Google_Protocol_Buffers
public import Google_Pubsub_Types

extension Google.Pubsub.Path.Project {
    public struct Topic: Sendable {
        package let contract: GooglePubsubContracts.API
        package let projectId: String
        package let topicId: String
    }
}

extension Google.Pubsub.Path.Project {
    public func topic(_ topicId: String) -> Google.Pubsub.Path.Project.Topic { .init(contract: contract, projectId: projectId, topicId: topicId) }
}

extension Google.Pubsub.Path.Project.Topic {
    public func get(fields: String? = nil) async throws(Google.Pubsub.Failure) -> Google.Pubsub.Topic {
        try await self.contract.projects.topics.get(projectId: self.projectId, topicId: self.topicId, GooglePubsubContracts.API.Projects.Topics.Request.GetQuery(fields: fields))
    }

    public func create(
        fields: String? = nil,
        ingestionDataSourceSettings: Google.Pubsub.IngestionDataSourceSettings? = nil,
        kmsKeyName: String? = nil,
        labels: [String: String]? = nil,
        messageRetentionDuration: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
        messageStoragePolicy: Google.Pubsub.MessageStoragePolicy? = nil,
        messageTransforms: [Google.Pubsub.MessageTransform]? = nil,
        name: String? = nil,
        satisfiesPzs: Bool? = nil,
        schemaSettings: Google.Pubsub.SchemaSettings? = nil,
        state: GooglePubsubContracts.API.Projects.Topics.Request.Create.State? = nil,
        tags: [String: String]? = nil
    ) async throws(Google.Pubsub.Failure) -> Google.Pubsub.Topic {
        try await self.contract.projects.topics.create(
            projectId: self.projectId,
            topicId: self.topicId,
            GooglePubsubContracts.API.Projects.Topics.Request.CreateQuery(fields: fields),
            GooglePubsubContracts.API.Projects.Topics.Request.Create(
                ingestionDataSourceSettings: ingestionDataSourceSettings,
                kmsKeyName: kmsKeyName,
                labels: labels,
                messageRetentionDuration: messageRetentionDuration,
                messageStoragePolicy: messageStoragePolicy,
                messageTransforms: messageTransforms,
                name: name,
                satisfiesPzs: satisfiesPzs,
                schemaSettings: schemaSettings,
                state: state,
                tags: tags
            )
        )
    }

    public func update(topic: Google.Pubsub.Topic, updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>, fields: String? = nil) async throws(Google.Pubsub.Failure) -> Google.Pubsub.Topic {
        try await self.contract.projects.topics.update(
            projectId: self.projectId,
            topicId: self.topicId,
            GooglePubsubContracts.API.Projects.Topics.Request.UpdateQuery(fields: fields),
            GooglePubsubContracts.API.Projects.Topics.Request.Update(topic: topic, updateMask: updateMask)
        )
    }

    public func delete() async throws(Google.Pubsub.Failure) { try await self.contract.projects.topics.delete(projectId: self.projectId, topicId: self.topicId) }

    public func getIamPolicy(optionsRequestedPolicyVersion: Int32? = nil, fields: String? = nil) async throws(Google.Pubsub.Failure) -> Google.Pubsub.Policy {
        try await self.contract.projects.topics.getIamPolicy(
            projectId: self.projectId,
            topicId: self.topicId,
            GooglePubsubContracts.API.Projects.Topics.Request.GetIamPolicyQuery(optionsRequestedPolicyVersion: optionsRequestedPolicyVersion, fields: fields)
        )
    }

    public func publish(messages: [Google.Pubsub.PubsubMessage], fields: String? = nil) async throws(Google.Pubsub.Failure) -> Google.Pubsub.PublishResponse {
        try await self.contract.projects.topics.publish(
            projectId: self.projectId,
            topicId: self.topicId,
            GooglePubsubContracts.API.Projects.Topics.Request.PublishQuery(fields: fields),
            GooglePubsubContracts.API.Projects.Topics.Request.Publish(messages: messages)
        )
    }

    public func setIamPolicy(policy: Google.Pubsub.Policy, fields: String? = nil) async throws(Google.Pubsub.Failure) -> Google.Pubsub.Policy {
        try await self.contract.projects.topics.setIamPolicy(
            projectId: self.projectId,
            topicId: self.topicId,
            GooglePubsubContracts.API.Projects.Topics.Request.SetIamPolicyQuery(fields: fields),
            GooglePubsubContracts.API.Projects.Topics.Request.SetIamPolicy(policy: policy)
        )
    }

    public func testIamPermissions(fields: String? = nil, permissions: [String]? = nil) async throws(Google.Pubsub.Failure) -> Google.Pubsub.TestIamPermissionsResponse {
        try await self.contract.projects.topics.testIamPermissions(
            projectId: self.projectId,
            topicId: self.topicId,
            GooglePubsubContracts.API.Projects.Topics.Request.TestIamPermissionsQuery(fields: fields),
            GooglePubsubContracts.API.Projects.Topics.Request.TestIamPermissions(permissions: permissions)
        )
    }
}

public import Google_Pubsub_Types

extension Google.Pubsub.Path.Project.Topic {
    public struct Snapshots: Sendable {
        package let contract: GooglePubsubContracts.API
        package let projectId: String
        package let topicId: String
    }
}

extension Google.Pubsub.Path.Project.Topic {
    public var snapshots: Google.Pubsub.Path.Project.Topic.Snapshots { .init(contract: contract, projectId: projectId, topicId: topicId) }
}

extension Google.Pubsub.Path.Project.Topic.Snapshots {
    public func list(pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) async throws(Google.Pubsub.Failure) -> Google.Pubsub.ListTopicSnapshotsResponse {
        try await self.contract.projects.topics.snapshots.list(
            projectId: self.projectId,
            topicId: self.topicId,
            GooglePubsubContracts.API.Projects.Topics.Snapshots.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }
}

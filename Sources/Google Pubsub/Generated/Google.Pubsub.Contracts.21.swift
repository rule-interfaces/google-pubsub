public import Google_Pubsub_Types

extension Google.Pubsub.Path.Project.Topic {
    public struct Subscriptions: Sendable {
        package let contract: GooglePubsubContracts.API
        package let projectId: String
        package let topicId: String
    }
}

extension Google.Pubsub.Path.Project.Topic {
    public var subscriptions: Google.Pubsub.Path.Project.Topic.Subscriptions { .init(contract: contract, projectId: projectId, topicId: topicId) }
}

extension Google.Pubsub.Path.Project.Topic.Subscriptions {
    public func list(pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) async throws(Google.Pubsub.Failure) -> Google.Pubsub.ListTopicSubscriptionsResponse {
        try await self.contract.projects.topics.subscriptions.list(
            projectId: self.projectId,
            topicId: self.topicId,
            GooglePubsubContracts.API.Projects.Topics.Subscriptions.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }
}

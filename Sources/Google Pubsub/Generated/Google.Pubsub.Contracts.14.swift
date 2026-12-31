public import Google_Pubsub_Types

extension Google.Pubsub.Path.Project {
    public struct Subscriptions: Sendable {
        package let contract: GooglePubsubContracts.API
        package let projectId: String
    }
}

extension Google.Pubsub.Path.Project {
    public var subscriptions: Google.Pubsub.Path.Project.Subscriptions { .init(contract: contract, projectId: projectId) }
}

extension Google.Pubsub.Path.Project.Subscriptions {
    public func list(pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) async throws(Google.Pubsub.Failure) -> Google.Pubsub.ListSubscriptionsResponse {
        try await self.contract.projects.subscriptions.list(
            projectId: self.projectId,
            GooglePubsubContracts.API.Projects.Subscriptions.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }
}

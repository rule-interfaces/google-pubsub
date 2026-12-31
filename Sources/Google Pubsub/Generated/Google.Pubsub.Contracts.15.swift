public import Google_Pubsub_Types

extension Google.Pubsub.Path.Project {
    public struct Topics: Sendable {
        package let contract: GooglePubsubContracts.API
        package let projectId: String
    }
}

extension Google.Pubsub.Path.Project {
    public var topics: Google.Pubsub.Path.Project.Topics { .init(contract: contract, projectId: projectId) }
}

extension Google.Pubsub.Path.Project.Topics {
    public func list(pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) async throws(Google.Pubsub.Failure) -> Google.Pubsub.ListTopicsResponse {
        try await self.contract.projects.topics.list(projectId: self.projectId, GooglePubsubContracts.API.Projects.Topics.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, fields: fields))
    }
}

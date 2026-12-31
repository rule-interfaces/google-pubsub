public import Google_Pubsub_Types

extension Google.Pubsub.Path.Project {
    public struct Snapshots: Sendable {
        package let contract: GooglePubsubContracts.API
        package let projectId: String
    }
}

extension Google.Pubsub.Path.Project {
    public var snapshots: Google.Pubsub.Path.Project.Snapshots { .init(contract: contract, projectId: projectId) }
}

extension Google.Pubsub.Path.Project.Snapshots {
    public func list(pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) async throws(Google.Pubsub.Failure) -> Google.Pubsub.ListSnapshotsResponse {
        try await self.contract.projects.snapshots.list(
            projectId: self.projectId,
            GooglePubsubContracts.API.Projects.Snapshots.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }
}

public import Google_Pubsub_Types

extension Google.Pubsub.Path {
    public struct Project: Sendable {
        package let contract: GooglePubsubContracts.API
        package let projectId: String
    }
}

extension Google.Pubsub.Path {
    public func project(_ projectId: String) -> Google.Pubsub.Path.Project { .init(contract: contract, projectId: projectId) }
}

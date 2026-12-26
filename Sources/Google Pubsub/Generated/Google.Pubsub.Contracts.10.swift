public import Google_Pubsub_Types

extension Google.Pubsub.Path {
    public struct Projects: Sendable {
        package let contract: GooglePubsubContracts.API
    }
}

extension Google.Pubsub.Path {
    public var projects: Google.Pubsub.Path.Projects { .init(contract: contract) }
}

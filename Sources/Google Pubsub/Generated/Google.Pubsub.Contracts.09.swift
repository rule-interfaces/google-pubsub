public import Google_Pubsub_Types

extension Google.Pubsub {
    public struct Path: Sendable {
        package let contract: GooglePubsubContracts.API

        public init(_ api: GooglePubsubContracts.API) { contract = api }
    }
}

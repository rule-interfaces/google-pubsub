import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Pubsub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListTopicsResponse: Hashable, Sendable, JSON.Coded {
        @Named("nextPageToken")
        public var nextPageToken: String?
        public var topics: [Google.Pubsub.Topic]?

        public init(nextPageToken: String? = nil, topics: [Google.Pubsub.Topic]? = nil) {
            self.nextPageToken = nextPageToken
            self.topics = topics
        }
    }
}

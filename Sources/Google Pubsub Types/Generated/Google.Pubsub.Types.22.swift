import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Pubsub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListTopicSubscriptionsResponse: Hashable, Sendable, JSON.Coded {
        @Named("nextPageToken")
        public var nextPageToken: String?
        public var subscriptions: [String]?

        public init(nextPageToken: String? = nil, subscriptions: [String]? = nil) {
            self.nextPageToken = nextPageToken
            self.subscriptions = subscriptions
        }
    }
}

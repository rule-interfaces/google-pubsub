import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Pubsub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListSubscriptionsResponse: Hashable, Sendable, JSON.Coded {
        @Named("nextPageToken")
        public var nextPageToken: String?
        public var subscriptions: [Google.Pubsub.Subscription]?

        public init(nextPageToken: String? = nil, subscriptions: [Google.Pubsub.Subscription]? = nil) {
            self.nextPageToken = nextPageToken
            self.subscriptions = subscriptions
        }
    }
}

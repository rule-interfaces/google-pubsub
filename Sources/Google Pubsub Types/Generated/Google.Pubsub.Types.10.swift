public import JSON
public import JSON_Macros

extension Google.Pubsub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalyticsHubSubscriptionInfo: Hashable, Sendable, JSON.Coded {
        public var listing: String?
        public var subscription: String?

        public init(listing: String? = nil, subscription: String? = nil) {
            self.listing = listing
            self.subscription = subscription
        }
    }
}

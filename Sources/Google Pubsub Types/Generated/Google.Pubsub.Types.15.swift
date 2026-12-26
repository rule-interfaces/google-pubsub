public import JSON
public import JSON_Macros

extension Google.Pubsub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExpirationPolicy: Hashable, Sendable, JSON.Coded {
        public var ttl: String?

        public init(ttl: String? = nil) {
            self.ttl = ttl
        }
    }
}

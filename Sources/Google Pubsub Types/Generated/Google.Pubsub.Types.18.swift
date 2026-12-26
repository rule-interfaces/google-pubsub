import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Pubsub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetryPolicy: Hashable, Sendable, JSON.Coded {
        @Named("maximumBackoff")
        public var maximumBackoff: String?
        @Named("minimumBackoff")
        public var minimumBackoff: String?

        public init(maximumBackoff: String? = nil, minimumBackoff: String? = nil) {
            self.maximumBackoff = maximumBackoff
            self.minimumBackoff = minimumBackoff
        }
    }
}

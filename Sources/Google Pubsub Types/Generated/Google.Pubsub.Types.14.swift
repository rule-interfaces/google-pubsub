import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Pubsub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeadLetterPolicy: Hashable, Sendable, JSON.Coded {
        @Named("deadLetterTopic")
        public var deadLetterTopic: String?
        @Named("maxDeliveryAttempts")
        public var maxDeliveryAttempts: Int32?

        public init(deadLetterTopic: String? = nil, maxDeliveryAttempts: Int32? = nil) {
            self.deadLetterTopic = deadLetterTopic
            self.maxDeliveryAttempts = maxDeliveryAttempts
        }
    }
}

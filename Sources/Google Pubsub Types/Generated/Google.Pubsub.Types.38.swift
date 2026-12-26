import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Pubsub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReceivedMessage: Hashable, Sendable, JSON.Coded {
        @Named("ackId")
        public var ackId: String?
        @Named("deliveryAttempt")
        public var deliveryAttempt: Int32?
        public var message: Google.Pubsub.PubsubMessage?

        public init(ackId: String? = nil, deliveryAttempt: Int32? = nil, message: Google.Pubsub.PubsubMessage? = nil) {
            self.ackId = ackId
            self.deliveryAttempt = deliveryAttempt
            self.message = message
        }
    }
}

import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Pubsub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PullResponse: Hashable, Sendable, JSON.Coded {
        @Named("receivedMessages")
        public var receivedMessages: [Google.Pubsub.ReceivedMessage]?

        public init(receivedMessages: [Google.Pubsub.ReceivedMessage]? = nil) {
            self.receivedMessages = receivedMessages
        }
    }
}

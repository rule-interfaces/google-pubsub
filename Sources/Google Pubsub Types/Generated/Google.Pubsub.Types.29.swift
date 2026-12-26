import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Pubsub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PublishResponse: Hashable, Sendable, JSON.Coded {
        @Named("messageIds")
        public var messageIds: [String]?

        public init(messageIds: [String]? = nil) {
            self.messageIds = messageIds
        }
    }
}

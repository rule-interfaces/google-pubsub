public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Google.Pubsub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PubsubMessage: Hashable, Sendable, JSON.Coded {
        public var attributes: [String: String]?
        public var data: IETF.RFC.`4648`.Base64.Bytes?
        @Named("messageId")
        public var messageId: String?
        @Named("orderingKey")
        public var orderingKey: String?
        @Named("publishTime")
        public var publishTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            attributes: [String: String]? = nil,
            data: IETF.RFC.`4648`.Base64.Bytes? = nil,
            messageId: String? = nil,
            orderingKey: String? = nil,
            publishTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.attributes = attributes
            self.data = data
            self.messageId = messageId
            self.orderingKey = orderingKey
            self.publishTime = publishTime
        }
    }
}

public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.Pubsub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Snapshot: Hashable, Sendable, JSON.Coded {
        @Named("expireTime")
        public var expireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var labels: [String: String]?
        public var name: String?
        public var topic: String?

        public init(expireTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, labels: [String: String]? = nil, name: String? = nil, topic: String? = nil) {
            self.expireTime = expireTime
            self.labels = labels
            self.name = name
            self.topic = topic
        }
    }
}

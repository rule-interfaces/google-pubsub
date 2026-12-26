public import Coder
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.Pubsub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExpirationPolicy: Hashable, Sendable, JSON.Coded {
        public var ttl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?

        public init(ttl: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil) {
            self.ttl = ttl
        }
    }
}

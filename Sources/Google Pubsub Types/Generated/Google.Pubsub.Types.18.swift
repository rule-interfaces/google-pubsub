public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.Pubsub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetryPolicy: Hashable, Sendable, JSON.Coded {
        @Named("maximumBackoff")
        public var maximumBackoff: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("minimumBackoff")
        public var minimumBackoff: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?

        public init(maximumBackoff: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil, minimumBackoff: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil) {
            self.maximumBackoff = maximumBackoff
            self.minimumBackoff = minimumBackoff
        }
    }
}

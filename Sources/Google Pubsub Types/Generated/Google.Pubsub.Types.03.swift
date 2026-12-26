import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Google.Pubsub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CompiledProtoSchema: Hashable, Sendable, JSON.Coded {
        @Named("compiledBytes")
        public var compiledBytes: IETF.RFC.`4648`.Base64.Bytes?
        @Named("rootMessage")
        public var rootMessage: String?

        public init(compiledBytes: IETF.RFC.`4648`.Base64.Bytes? = nil, rootMessage: String? = nil) {
            self.compiledBytes = compiledBytes
            self.rootMessage = rootMessage
        }
    }
}

public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Google.Pubsub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Policy: Hashable, Sendable, JSON.Coded {
        public var bindings: [Google.Pubsub.Binding]?
        public var etag: IETF.RFC.`4648`.Base64.Bytes?
        public var version: Int32?

        public init(bindings: [Google.Pubsub.Binding]? = nil, etag: IETF.RFC.`4648`.Base64.Bytes? = nil, version: Int32? = nil) {
            self.bindings = bindings
            self.etag = etag
            self.version = version
        }
    }
}

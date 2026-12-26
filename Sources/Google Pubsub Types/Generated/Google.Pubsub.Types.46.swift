import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Google.Pubsub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DelimitedKey: Hashable, Sendable, JSON.Coded {
        public var delimiter: IETF.RFC.`4648`.Base64.Bytes?
        @Named("keyFields")
        public var keyFields: [String]?

        public init(delimiter: IETF.RFC.`4648`.Base64.Bytes? = nil, keyFields: [String]? = nil) {
            self.delimiter = delimiter
            self.keyFields = keyFields
        }
    }
}

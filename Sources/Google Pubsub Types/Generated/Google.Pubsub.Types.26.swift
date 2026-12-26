import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Pubsub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SchemaSettings: Hashable, Sendable, JSON.Coded {
        public var encoding: Google.Pubsub.SchemaSettings.Encoding?
        @Named("firstRevisionId")
        public var firstRevisionId: String?
        @Named("lastRevisionId")
        public var lastRevisionId: String?
        public var schema: String?

        public init(encoding: Google.Pubsub.SchemaSettings.Encoding? = nil, firstRevisionId: String? = nil, lastRevisionId: String? = nil, schema: String? = nil) {
            self.encoding = encoding
            self.firstRevisionId = firstRevisionId
            self.lastRevisionId = lastRevisionId
            self.schema = schema
        }
    }
}

extension Google.Pubsub.SchemaSettings.Encoding {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ENCODING_UNSPECIFIED": .encodingUnspecified
            case "JSON": .json
            case "BINARY": .binary
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .encodingUnspecified: "ENCODING_UNSPECIFIED"
        case .json: "JSON"
        case .binary: "BINARY"
        case .other(let value): value
        }
    }
}

extension Google.Pubsub.SchemaSettings {
    public enum Encoding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case encodingUnspecified
        case json
        case binary
        case other(String)
    }
}

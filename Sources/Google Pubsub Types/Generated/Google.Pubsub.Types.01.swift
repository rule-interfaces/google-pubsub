public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.Pubsub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Schema: Hashable, Sendable, JSON.Coded {
        @Named("compiledProtoSchema")
        public var compiledProtoSchema: Google.Pubsub.CompiledProtoSchema?
        public var definition: String?
        public var name: String?
        @Named("revisionCreateTime")
        public var revisionCreateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("revisionId")
        public var revisionId: String?
        public var type: Google.Pubsub.Schema.TypeValue?

        public init(
            compiledProtoSchema: Google.Pubsub.CompiledProtoSchema? = nil,
            definition: String? = nil,
            name: String? = nil,
            revisionCreateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            revisionId: String? = nil,
            type: Google.Pubsub.Schema.TypeValue? = nil
        ) {
            self.compiledProtoSchema = compiledProtoSchema
            self.definition = definition
            self.name = name
            self.revisionCreateTime = revisionCreateTime
            self.revisionId = revisionId
            self.type = type
        }
    }
}

extension Google.Pubsub.Schema.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TYPE_UNSPECIFIED": .typeUnspecified
            case "PROTOCOL_BUFFER": .protocolBuffer
            case "AVRO": .avro
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .typeUnspecified: "TYPE_UNSPECIFIED"
        case .protocolBuffer: "PROTOCOL_BUFFER"
        case .avro: "AVRO"
        case .other(let value): value
        }
    }
}

extension Google.Pubsub.Schema {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case typeUnspecified
        case protocolBuffer
        case avro
        case other(String)
    }
}

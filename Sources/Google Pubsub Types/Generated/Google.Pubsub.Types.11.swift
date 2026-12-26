import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Pubsub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BigQueryConfig: Hashable, Sendable, JSON.Coded {
        @Named("dropUnknownFields")
        public var dropUnknownFields: Bool?
        @Named("serviceAccountEmail")
        public var serviceAccountEmail: String?
        public var state: Google.Pubsub.BigQueryConfig.State?
        public var table: String?
        @Named("useTableSchema")
        public var useTableSchema: Bool?
        @Named("useTopicSchema")
        public var useTopicSchema: Bool?
        @Named("writeMetadata")
        public var writeMetadata: Bool?

        public init(
            dropUnknownFields: Bool? = nil,
            serviceAccountEmail: String? = nil,
            state: Google.Pubsub.BigQueryConfig.State? = nil,
            table: String? = nil,
            useTableSchema: Bool? = nil,
            useTopicSchema: Bool? = nil,
            writeMetadata: Bool? = nil
        ) {
            self.dropUnknownFields = dropUnknownFields
            self.serviceAccountEmail = serviceAccountEmail
            self.state = state
            self.table = table
            self.useTableSchema = useTableSchema
            self.useTopicSchema = useTopicSchema
            self.writeMetadata = writeMetadata
        }
    }
}

extension Google.Pubsub.BigQueryConfig.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATE_UNSPECIFIED": .stateUnspecified
            case "ACTIVE": .active
            case "PERMISSION_DENIED": .permissionDenied
            case "NOT_FOUND": .notFound
            case "SCHEMA_MISMATCH": .schemaMismatch
            case "IN_TRANSIT_LOCATION_RESTRICTION": .inTransitLocationRestriction
            case "VERTEX_AI_LOCATION_RESTRICTION": .vertexAiLocationRestriction
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stateUnspecified: "STATE_UNSPECIFIED"
        case .active: "ACTIVE"
        case .permissionDenied: "PERMISSION_DENIED"
        case .notFound: "NOT_FOUND"
        case .schemaMismatch: "SCHEMA_MISMATCH"
        case .inTransitLocationRestriction: "IN_TRANSIT_LOCATION_RESTRICTION"
        case .vertexAiLocationRestriction: "VERTEX_AI_LOCATION_RESTRICTION"
        case .other(let value): value
        }
    }
}

extension Google.Pubsub.BigQueryConfig {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case active
        case permissionDenied
        case notFound
        case schemaMismatch
        case inTransitLocationRestriction
        case vertexAiLocationRestriction
        case other(String)
    }
}

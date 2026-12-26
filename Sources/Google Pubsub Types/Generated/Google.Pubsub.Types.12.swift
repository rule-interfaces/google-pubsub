import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Pubsub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BigtableConfig: Hashable, Sendable, JSON.Coded {
        @Named("appProfileId")
        public var appProfileId: String?
        @Named("columnFamilyMapping")
        public var columnFamilyMapping: Google.Pubsub.ColumnFamilyMapping?
        @Named("serviceAccountEmail")
        public var serviceAccountEmail: String?
        public var state: Google.Pubsub.BigtableConfig.State?
        public var table: String?
        @Named("writeMetadata")
        public var writeMetadata: Bool?

        public init(
            appProfileId: String? = nil,
            columnFamilyMapping: Google.Pubsub.ColumnFamilyMapping? = nil,
            serviceAccountEmail: String? = nil,
            state: Google.Pubsub.BigtableConfig.State? = nil,
            table: String? = nil,
            writeMetadata: Bool? = nil
        ) {
            self.appProfileId = appProfileId
            self.columnFamilyMapping = columnFamilyMapping
            self.serviceAccountEmail = serviceAccountEmail
            self.state = state
            self.table = table
            self.writeMetadata = writeMetadata
        }
    }
}

extension Google.Pubsub.BigtableConfig.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATE_UNSPECIFIED": .stateUnspecified
            case "ACTIVE": .active
            case "NOT_FOUND": .notFound
            case "APP_PROFILE_MISCONFIGURED": .appProfileMisconfigured
            case "PERMISSION_DENIED": .permissionDenied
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
        case .notFound: "NOT_FOUND"
        case .appProfileMisconfigured: "APP_PROFILE_MISCONFIGURED"
        case .permissionDenied: "PERMISSION_DENIED"
        case .schemaMismatch: "SCHEMA_MISMATCH"
        case .inTransitLocationRestriction: "IN_TRANSIT_LOCATION_RESTRICTION"
        case .vertexAiLocationRestriction: "VERTEX_AI_LOCATION_RESTRICTION"
        case .other(let value): value
        }
    }
}

extension Google.Pubsub.BigtableConfig {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case active
        case notFound
        case appProfileMisconfigured
        case permissionDenied
        case schemaMismatch
        case inTransitLocationRestriction
        case vertexAiLocationRestriction
        case other(String)
    }
}

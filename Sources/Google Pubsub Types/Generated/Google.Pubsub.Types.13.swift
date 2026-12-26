public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.Pubsub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudStorageConfig: Hashable, Sendable, JSON.Coded {
        @Named("avroConfig")
        public var avroConfig: Google.Pubsub.AvroConfig?
        public var bucket: String?
        @Named("filenameDatetimeFormat")
        public var filenameDatetimeFormat: String?
        @Named("filenamePrefix")
        public var filenamePrefix: String?
        @Named("filenameSuffix")
        public var filenameSuffix: String?
        @Named("maxBytes")
        public var maxBytes: Coder::Coder.Text<Int64>?
        @Named("maxDuration")
        public var maxDuration: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("maxMessages")
        public var maxMessages: Coder::Coder.Text<Int64>?
        @Named("serviceAccountEmail")
        public var serviceAccountEmail: String?
        public var state: Google.Pubsub.CloudStorageConfig.State?
        @Named("textConfig")
        public var textConfig: JSON?

        public init(
            avroConfig: Google.Pubsub.AvroConfig? = nil,
            bucket: String? = nil,
            filenameDatetimeFormat: String? = nil,
            filenamePrefix: String? = nil,
            filenameSuffix: String? = nil,
            maxBytes: Coder::Coder.Text<Int64>? = nil,
            maxDuration: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            maxMessages: Coder::Coder.Text<Int64>? = nil,
            serviceAccountEmail: String? = nil,
            state: Google.Pubsub.CloudStorageConfig.State? = nil,
            textConfig: JSON? = nil
        ) {
            self.avroConfig = avroConfig
            self.bucket = bucket
            self.filenameDatetimeFormat = filenameDatetimeFormat
            self.filenamePrefix = filenamePrefix
            self.filenameSuffix = filenameSuffix
            self.maxBytes = maxBytes
            self.maxDuration = maxDuration
            self.maxMessages = maxMessages
            self.serviceAccountEmail = serviceAccountEmail
            self.state = state
            self.textConfig = textConfig
        }
    }
}

extension Google.Pubsub.CloudStorageConfig.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATE_UNSPECIFIED": .stateUnspecified
            case "ACTIVE": .active
            case "PERMISSION_DENIED": .permissionDenied
            case "NOT_FOUND": .notFound
            case "IN_TRANSIT_LOCATION_RESTRICTION": .inTransitLocationRestriction
            case "SCHEMA_MISMATCH": .schemaMismatch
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
        case .inTransitLocationRestriction: "IN_TRANSIT_LOCATION_RESTRICTION"
        case .schemaMismatch: "SCHEMA_MISMATCH"
        case .vertexAiLocationRestriction: "VERTEX_AI_LOCATION_RESTRICTION"
        case .other(let value): value
        }
    }
}

extension Google.Pubsub.CloudStorageConfig {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case active
        case permissionDenied
        case notFound
        case inTransitLocationRestriction
        case schemaMismatch
        case vertexAiLocationRestriction
        case other(String)
    }
}

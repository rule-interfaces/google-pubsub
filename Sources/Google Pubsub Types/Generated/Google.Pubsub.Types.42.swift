public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.Pubsub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudStorage: Hashable, Sendable, JSON.Coded {
        @Named("avroFormat")
        public var avroFormat: JSON?
        public var bucket: String?
        @Named("matchGlob")
        public var matchGlob: String?
        @Named("minimumObjectCreateTime")
        public var minimumObjectCreateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("pubsubAvroFormat")
        public var pubsubAvroFormat: JSON?
        public var state: Google.Pubsub.CloudStorage.State?
        @Named("textFormat")
        public var textFormat: Google.Pubsub.TextFormat?

        public init(
            avroFormat: JSON? = nil,
            bucket: String? = nil,
            matchGlob: String? = nil,
            minimumObjectCreateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            pubsubAvroFormat: JSON? = nil,
            state: Google.Pubsub.CloudStorage.State? = nil,
            textFormat: Google.Pubsub.TextFormat? = nil
        ) {
            self.avroFormat = avroFormat
            self.bucket = bucket
            self.matchGlob = matchGlob
            self.minimumObjectCreateTime = minimumObjectCreateTime
            self.pubsubAvroFormat = pubsubAvroFormat
            self.state = state
            self.textFormat = textFormat
        }
    }
}

extension Google.Pubsub.CloudStorage.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATE_UNSPECIFIED": .stateUnspecified
            case "ACTIVE": .active
            case "CLOUD_STORAGE_PERMISSION_DENIED": .cloudStoragePermissionDenied
            case "PUBLISH_PERMISSION_DENIED": .publishPermissionDenied
            case "BUCKET_NOT_FOUND": .bucketNotFound
            case "TOO_MANY_OBJECTS": .tooManyObjects
            case "CONFLICTING_REGION_CONSTRAINTS": .conflictingRegionConstraints
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stateUnspecified: "STATE_UNSPECIFIED"
        case .active: "ACTIVE"
        case .cloudStoragePermissionDenied: "CLOUD_STORAGE_PERMISSION_DENIED"
        case .publishPermissionDenied: "PUBLISH_PERMISSION_DENIED"
        case .bucketNotFound: "BUCKET_NOT_FOUND"
        case .tooManyObjects: "TOO_MANY_OBJECTS"
        case .conflictingRegionConstraints: "CONFLICTING_REGION_CONSTRAINTS"
        case .other(let value): value
        }
    }
}

extension Google.Pubsub.CloudStorage {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case active
        case cloudStoragePermissionDenied
        case publishPermissionDenied
        case bucketNotFound
        case tooManyObjects
        case conflictingRegionConstraints
        case other(String)
    }
}

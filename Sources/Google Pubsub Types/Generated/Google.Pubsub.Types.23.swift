public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.Pubsub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Topic: Hashable, Sendable, JSON.Coded {
        @Named("ingestionDataSourceSettings")
        public var ingestionDataSourceSettings: Google.Pubsub.IngestionDataSourceSettings?
        @Named("kmsKeyName")
        public var kmsKeyName: String?
        public var labels: [String: String]?
        @Named("messageRetentionDuration")
        public var messageRetentionDuration: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("messageStoragePolicy")
        public var messageStoragePolicy: Google.Pubsub.MessageStoragePolicy?
        @Named("messageTransforms")
        public var messageTransforms: [Google.Pubsub.MessageTransform]?
        public var name: String?
        @Named("satisfiesPzs")
        public var satisfiesPzs: Bool?
        @Named("schemaSettings")
        public var schemaSettings: Google.Pubsub.SchemaSettings?
        public var state: Google.Pubsub.Topic.State?
        public var tags: [String: String]?

        @inline(never)
        public init(
            ingestionDataSourceSettings: Google.Pubsub.IngestionDataSourceSettings? = nil,
            kmsKeyName: String? = nil,
            labels: [String: String]? = nil,
            messageRetentionDuration: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            messageStoragePolicy: Google.Pubsub.MessageStoragePolicy? = nil,
            messageTransforms: [Google.Pubsub.MessageTransform]? = nil,
            name: String? = nil,
            satisfiesPzs: Bool? = nil,
            schemaSettings: Google.Pubsub.SchemaSettings? = nil,
            state: Google.Pubsub.Topic.State? = nil,
            tags: [String: String]? = nil
        ) {
            self.ingestionDataSourceSettings = ingestionDataSourceSettings
            self.kmsKeyName = kmsKeyName
            self.labels = labels
            self.messageRetentionDuration = messageRetentionDuration
            self.messageStoragePolicy = messageStoragePolicy
            self.messageTransforms = messageTransforms
            self.name = name
            self.satisfiesPzs = satisfiesPzs
            self.schemaSettings = schemaSettings
            self.state = state
            self.tags = tags
        }
    }
}

extension Google.Pubsub.Topic.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATE_UNSPECIFIED": .stateUnspecified
            case "ACTIVE": .active
            case "INGESTION_RESOURCE_ERROR": .ingestionResourceError
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stateUnspecified: "STATE_UNSPECIFIED"
        case .active: "ACTIVE"
        case .ingestionResourceError: "INGESTION_RESOURCE_ERROR"
        case .other(let value): value
        }
    }
}

extension Google.Pubsub.Topic {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case active
        case ingestionResourceError
        case other(String)
    }
}

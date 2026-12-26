import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Pubsub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConfluentCloud: Hashable, Sendable, JSON.Coded {
        @Named("bootstrapServer")
        public var bootstrapServer: String?
        @Named("clusterId")
        public var clusterId: String?
        @Named("gcpServiceAccount")
        public var gcpServiceAccount: String?
        @Named("identityPoolId")
        public var identityPoolId: String?
        public var state: Google.Pubsub.ConfluentCloud.State?
        public var topic: String?

        public init(
            bootstrapServer: String? = nil,
            clusterId: String? = nil,
            gcpServiceAccount: String? = nil,
            identityPoolId: String? = nil,
            state: Google.Pubsub.ConfluentCloud.State? = nil,
            topic: String? = nil
        ) {
            self.bootstrapServer = bootstrapServer
            self.clusterId = clusterId
            self.gcpServiceAccount = gcpServiceAccount
            self.identityPoolId = identityPoolId
            self.state = state
            self.topic = topic
        }
    }
}

extension Google.Pubsub.ConfluentCloud.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATE_UNSPECIFIED": .stateUnspecified
            case "ACTIVE": .active
            case "CONFLUENT_CLOUD_PERMISSION_DENIED": .confluentCloudPermissionDenied
            case "PUBLISH_PERMISSION_DENIED": .publishPermissionDenied
            case "UNREACHABLE_BOOTSTRAP_SERVER": .unreachableBootstrapServer
            case "CLUSTER_NOT_FOUND": .clusterNotFound
            case "TOPIC_NOT_FOUND": .topicNotFound
            case "CONFLICTING_REGION_CONSTRAINTS": .conflictingRegionConstraints
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stateUnspecified: "STATE_UNSPECIFIED"
        case .active: "ACTIVE"
        case .confluentCloudPermissionDenied: "CONFLUENT_CLOUD_PERMISSION_DENIED"
        case .publishPermissionDenied: "PUBLISH_PERMISSION_DENIED"
        case .unreachableBootstrapServer: "UNREACHABLE_BOOTSTRAP_SERVER"
        case .clusterNotFound: "CLUSTER_NOT_FOUND"
        case .topicNotFound: "TOPIC_NOT_FOUND"
        case .conflictingRegionConstraints: "CONFLICTING_REGION_CONSTRAINTS"
        case .other(let value): value
        }
    }
}

extension Google.Pubsub.ConfluentCloud {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case active
        case confluentCloudPermissionDenied
        case publishPermissionDenied
        case unreachableBootstrapServer
        case clusterNotFound
        case topicNotFound
        case conflictingRegionConstraints
        case other(String)
    }
}

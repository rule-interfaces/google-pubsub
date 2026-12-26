import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Pubsub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AwsMsk: Hashable, Sendable, JSON.Coded {
        @Named("awsRoleArn")
        public var awsRoleArn: String?
        @Named("clusterArn")
        public var clusterArn: String?
        @Named("gcpServiceAccount")
        public var gcpServiceAccount: String?
        public var state: Google.Pubsub.AwsMsk.State?
        public var topic: String?

        public init(awsRoleArn: String? = nil, clusterArn: String? = nil, gcpServiceAccount: String? = nil, state: Google.Pubsub.AwsMsk.State? = nil, topic: String? = nil) {
            self.awsRoleArn = awsRoleArn
            self.clusterArn = clusterArn
            self.gcpServiceAccount = gcpServiceAccount
            self.state = state
            self.topic = topic
        }
    }
}

extension Google.Pubsub.AwsMsk.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATE_UNSPECIFIED": .stateUnspecified
            case "ACTIVE": .active
            case "MSK_PERMISSION_DENIED": .mskPermissionDenied
            case "PUBLISH_PERMISSION_DENIED": .publishPermissionDenied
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
        case .mskPermissionDenied: "MSK_PERMISSION_DENIED"
        case .publishPermissionDenied: "PUBLISH_PERMISSION_DENIED"
        case .clusterNotFound: "CLUSTER_NOT_FOUND"
        case .topicNotFound: "TOPIC_NOT_FOUND"
        case .conflictingRegionConstraints: "CONFLICTING_REGION_CONSTRAINTS"
        case .other(let value): value
        }
    }
}

extension Google.Pubsub.AwsMsk {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case active
        case mskPermissionDenied
        case publishPermissionDenied
        case clusterNotFound
        case topicNotFound
        case conflictingRegionConstraints
        case other(String)
    }
}

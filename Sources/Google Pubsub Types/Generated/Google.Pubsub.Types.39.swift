import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.Pubsub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AwsKinesis: Hashable, Sendable, JSON.Coded {
        @Named("awsRoleArn")
        public var awsRoleArn: String?
        @Named("consumerArn")
        public var consumerArn: String?
        @Named("gcpServiceAccount")
        public var gcpServiceAccount: String?
        public var state: Google.Pubsub.AwsKinesis.State?
        @Named("streamArn")
        public var streamArn: String?

        public init(awsRoleArn: String? = nil, consumerArn: String? = nil, gcpServiceAccount: String? = nil, state: Google.Pubsub.AwsKinesis.State? = nil, streamArn: String? = nil) {
            self.awsRoleArn = awsRoleArn
            self.consumerArn = consumerArn
            self.gcpServiceAccount = gcpServiceAccount
            self.state = state
            self.streamArn = streamArn
        }
    }
}

extension Google.Pubsub.AwsKinesis.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATE_UNSPECIFIED": .stateUnspecified
            case "ACTIVE": .active
            case "KINESIS_PERMISSION_DENIED": .kinesisPermissionDenied
            case "PUBLISH_PERMISSION_DENIED": .publishPermissionDenied
            case "STREAM_NOT_FOUND": .streamNotFound
            case "CONSUMER_NOT_FOUND": .consumerNotFound
            case "CONFLICTING_REGION_CONSTRAINTS": .conflictingRegionConstraints
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stateUnspecified: "STATE_UNSPECIFIED"
        case .active: "ACTIVE"
        case .kinesisPermissionDenied: "KINESIS_PERMISSION_DENIED"
        case .publishPermissionDenied: "PUBLISH_PERMISSION_DENIED"
        case .streamNotFound: "STREAM_NOT_FOUND"
        case .consumerNotFound: "CONSUMER_NOT_FOUND"
        case .conflictingRegionConstraints: "CONFLICTING_REGION_CONSTRAINTS"
        case .other(let value): value
        }
    }
}

extension Google.Pubsub.AwsKinesis {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case active
        case kinesisPermissionDenied
        case publishPermissionDenied
        case streamNotFound
        case consumerNotFound
        case conflictingRegionConstraints
        case other(String)
    }
}

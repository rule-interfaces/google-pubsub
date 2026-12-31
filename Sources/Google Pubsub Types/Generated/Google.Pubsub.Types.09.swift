public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.Pubsub {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Subscription: Hashable, Sendable, JSON.Coded {
        @Named("ackDeadlineSeconds")
        public var ackDeadlineSeconds: Int32?
        @Named("analyticsHubSubscriptionInfo")
        public var analyticsHubSubscriptionInfo: Google.Pubsub.AnalyticsHubSubscriptionInfo?
        @Named("bigqueryConfig")
        public var bigqueryConfig: Google.Pubsub.BigQueryConfig?
        @Named("bigtableConfig")
        public var bigtableConfig: Google.Pubsub.BigtableConfig?
        @Named("cloudStorageConfig")
        public var cloudStorageConfig: Google.Pubsub.CloudStorageConfig?
        @Named("deadLetterPolicy")
        public var deadLetterPolicy: Google.Pubsub.DeadLetterPolicy?
        public var detached: Bool?
        @Named("enableExactlyOnceDelivery")
        public var enableExactlyOnceDelivery: Bool?
        @Named("enableMessageOrdering")
        public var enableMessageOrdering: Bool?
        @Named("expirationPolicy")
        public var expirationPolicy: Google.Pubsub.ExpirationPolicy?
        public var filter: String?
        public var labels: [String: String]?
        @Named("messageRetentionDuration")
        public var messageRetentionDuration: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        @Named("messageTransforms")
        public var messageTransforms: [Google.Pubsub.MessageTransform]?
        public var name: String?
        @Named("pushConfig")
        public var pushConfig: Google.Pubsub.PushConfig?
        @Named("retainAckedMessages")
        public var retainAckedMessages: Bool?
        @Named("retryPolicy")
        public var retryPolicy: Google.Pubsub.RetryPolicy?
        public var state: Google.Pubsub.Subscription.State?
        public var tags: [String: String]?
        public var topic: String?
        @Named("topicMessageRetentionDuration")
        public var topicMessageRetentionDuration: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?

        @inline(never)
        public init(
            ackDeadlineSeconds: Int32? = nil,
            analyticsHubSubscriptionInfo: Google.Pubsub.AnalyticsHubSubscriptionInfo? = nil,
            bigqueryConfig: Google.Pubsub.BigQueryConfig? = nil,
            bigtableConfig: Google.Pubsub.BigtableConfig? = nil,
            cloudStorageConfig: Google.Pubsub.CloudStorageConfig? = nil,
            deadLetterPolicy: Google.Pubsub.DeadLetterPolicy? = nil,
            detached: Bool? = nil,
            enableExactlyOnceDelivery: Bool? = nil,
            enableMessageOrdering: Bool? = nil,
            expirationPolicy: Google.Pubsub.ExpirationPolicy? = nil,
            filter: String? = nil,
            labels: [String: String]? = nil,
            messageRetentionDuration: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            messageTransforms: [Google.Pubsub.MessageTransform]? = nil,
            name: String? = nil,
            pushConfig: Google.Pubsub.PushConfig? = nil,
            retainAckedMessages: Bool? = nil,
            retryPolicy: Google.Pubsub.RetryPolicy? = nil,
            state: Google.Pubsub.Subscription.State? = nil,
            tags: [String: String]? = nil,
            topic: String? = nil,
            topicMessageRetentionDuration: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil
        ) {
            self.ackDeadlineSeconds = ackDeadlineSeconds
            self.analyticsHubSubscriptionInfo = analyticsHubSubscriptionInfo
            self.bigqueryConfig = bigqueryConfig
            self.bigtableConfig = bigtableConfig
            self.cloudStorageConfig = cloudStorageConfig
            self.deadLetterPolicy = deadLetterPolicy
            self.detached = detached
            self.enableExactlyOnceDelivery = enableExactlyOnceDelivery
            self.enableMessageOrdering = enableMessageOrdering
            self.expirationPolicy = expirationPolicy
            self.filter = filter
            self.labels = labels
            self.messageRetentionDuration = messageRetentionDuration
            self.messageTransforms = messageTransforms
            self.name = name
            self.pushConfig = pushConfig
            self.retainAckedMessages = retainAckedMessages
            self.retryPolicy = retryPolicy
            self.state = state
            self.tags = tags
            self.topic = topic
            self.topicMessageRetentionDuration = topicMessageRetentionDuration
        }
    }
}

extension Google.Pubsub.Subscription.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STATE_UNSPECIFIED": .stateUnspecified
            case "ACTIVE": .active
            case "RESOURCE_ERROR": .resourceError
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stateUnspecified: "STATE_UNSPECIFIED"
        case .active: "ACTIVE"
        case .resourceError: "RESOURCE_ERROR"
        case .other(let value): value
        }
    }
}

extension Google.Pubsub.Subscription {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case active
        case resourceError
        case other(String)
    }
}

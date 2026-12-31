public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_Form
import Google_Protocol_Buffers_JSON
public import Google_Pubsub_Types
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GooglePubsubContracts.API.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Subscriptions: Subscriptions.Interface, Sendable {
        public protocol Interface {
            func acknowledge(projectId: String, subscriptionId: String, _ request: GooglePubsubContracts.API.Projects.Subscriptions.Request.Acknowledge) async throws(Google.Pubsub.Failure)
            func detach(projectId: String, subscriptionId: String, _ query: GooglePubsubContracts.API.Projects.Subscriptions.Request.DetachQuery) async throws(Google.Pubsub.Failure) -> JSON
            func getIamPolicy(
                projectId: String,
                subscriptionId: String,
                _ query: GooglePubsubContracts.API.Projects.Subscriptions.Request.GetIamPolicyQuery
            ) async throws(Google.Pubsub.Failure) -> Google.Pubsub.Policy
            func modifyAckDeadline(projectId: String, subscriptionId: String, _ request: GooglePubsubContracts.API.Projects.Subscriptions.Request.ModifyAckDeadline) async throws(Google.Pubsub.Failure)
            func modifyPushConfig(projectId: String, subscriptionId: String, _ request: GooglePubsubContracts.API.Projects.Subscriptions.Request.ModifyPushConfig) async throws(Google.Pubsub.Failure)
            func pull(
                projectId: String,
                subscriptionId: String,
                _ query: GooglePubsubContracts.API.Projects.Subscriptions.Request.PullQuery,
                _ request: GooglePubsubContracts.API.Projects.Subscriptions.Request.Pull
            ) async throws(Google.Pubsub.Failure) -> Google.Pubsub.PullResponse
            func seek(
                projectId: String,
                subscriptionId: String,
                _ query: GooglePubsubContracts.API.Projects.Subscriptions.Request.SeekQuery,
                _ request: GooglePubsubContracts.API.Projects.Subscriptions.Request.Seek
            ) async throws(Google.Pubsub.Failure) -> JSON
            func setIamPolicy(
                projectId: String,
                subscriptionId: String,
                _ query: GooglePubsubContracts.API.Projects.Subscriptions.Request.SetIamPolicyQuery,
                _ request: GooglePubsubContracts.API.Projects.Subscriptions.Request.SetIamPolicy
            ) async throws(Google.Pubsub.Failure) -> Google.Pubsub.Policy
            func testIamPermissions(
                projectId: String,
                subscriptionId: String,
                _ query: GooglePubsubContracts.API.Projects.Subscriptions.Request.TestIamPermissionsQuery,
                _ request: GooglePubsubContracts.API.Projects.Subscriptions.Request.TestIamPermissions
            ) async throws(Google.Pubsub.Failure) -> Google.Pubsub.TestIamPermissionsResponse
            func get(
                projectId: String,
                subscriptionId: String,
                _ query: GooglePubsubContracts.API.Projects.Subscriptions.Request.GetQuery
            ) async throws(Google.Pubsub.Failure) -> Google.Pubsub.Subscription
            func create(
                projectId: String,
                subscriptionId: String,
                _ query: GooglePubsubContracts.API.Projects.Subscriptions.Request.CreateQuery,
                _ request: GooglePubsubContracts.API.Projects.Subscriptions.Request.Create
            ) async throws(Google.Pubsub.Failure) -> Google.Pubsub.Subscription
            func update(
                projectId: String,
                subscriptionId: String,
                _ query: GooglePubsubContracts.API.Projects.Subscriptions.Request.UpdateQuery,
                _ request: GooglePubsubContracts.API.Projects.Subscriptions.Request.Update
            ) async throws(Google.Pubsub.Failure) -> Google.Pubsub.Subscription
            func delete(projectId: String, subscriptionId: String) async throws(Google.Pubsub.Failure)
            func list(projectId: String, _ query: GooglePubsubContracts.API.Projects.Subscriptions.Request.ListQuery) async throws(Google.Pubsub.Failure) -> Google.Pubsub.ListSubscriptionsResponse
        }
    }
}

extension GooglePubsubContracts.API.Projects.Subscriptions: HTTP.Interface {}

extension GooglePubsubContracts.API.Projects.Subscriptions.Acknowledge: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "subscriptions"
        HTTP.Segment.Value<String>(ending: ":acknowledge")
        HTTP.Body.json(GooglePubsubContracts.API.Projects.Subscriptions.Request.Acknowledge.self)
    }
}

extension GooglePubsubContracts.API.Projects.Subscriptions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "subscriptions"
        \.subscriptionId
        HTTP.Query.form(GooglePubsubContracts.API.Projects.Subscriptions.Request.GetQuery.self)
    }
}

extension GooglePubsubContracts.API.Projects.Subscriptions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/projects"
        \.projectId
        "subscriptions"
        \.subscriptionId
        HTTP.Query.form(GooglePubsubContracts.API.Projects.Subscriptions.Request.CreateQuery.self)
        HTTP.Body.json(GooglePubsubContracts.API.Projects.Subscriptions.Request.Create.self)
    }
}

extension GooglePubsubContracts.API.Projects.Subscriptions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.projectId
        "subscriptions"
        \.subscriptionId
        HTTP.Query.form(GooglePubsubContracts.API.Projects.Subscriptions.Request.UpdateQuery.self)
        HTTP.Body.json(GooglePubsubContracts.API.Projects.Subscriptions.Request.Update.self)
    }
}

extension GooglePubsubContracts.API.Projects.Subscriptions.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "subscriptions"
        \.subscriptionId
    }
}

extension GooglePubsubContracts.API.Projects.Subscriptions.Detach: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "subscriptions"
        HTTP.Segment.Value<String>(ending: ":detach")
        HTTP.Query.form(GooglePubsubContracts.API.Projects.Subscriptions.Request.DetachQuery.self)
    }
}

extension GooglePubsubContracts.API.Projects.Subscriptions.GetIamPolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "subscriptions"
        HTTP.Segment.Value<String>(ending: ":getIamPolicy")
        HTTP.Query.form(GooglePubsubContracts.API.Projects.Subscriptions.Request.GetIamPolicyQuery.self)
    }
}

extension GooglePubsubContracts.API.Projects.Subscriptions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "subscriptions"
        HTTP.Query.form(GooglePubsubContracts.API.Projects.Subscriptions.Request.ListQuery.self)
    }
}

extension GooglePubsubContracts.API.Projects.Subscriptions.ModifyAckDeadline: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "subscriptions"
        HTTP.Segment.Value<String>(ending: ":modifyAckDeadline")
        HTTP.Body.json(GooglePubsubContracts.API.Projects.Subscriptions.Request.ModifyAckDeadline.self)
    }
}

extension GooglePubsubContracts.API.Projects.Subscriptions.ModifyPushConfig: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "subscriptions"
        HTTP.Segment.Value<String>(ending: ":modifyPushConfig")
        HTTP.Body.json(GooglePubsubContracts.API.Projects.Subscriptions.Request.ModifyPushConfig.self)
    }
}

extension GooglePubsubContracts.API.Projects.Subscriptions.Pull: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "subscriptions"
        HTTP.Segment.Value<String>(ending: ":pull")
        HTTP.Query.form(GooglePubsubContracts.API.Projects.Subscriptions.Request.PullQuery.self)
        HTTP.Body.json(GooglePubsubContracts.API.Projects.Subscriptions.Request.Pull.self)
    }
}

extension GooglePubsubContracts.API.Projects.Subscriptions.Seek: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "subscriptions"
        HTTP.Segment.Value<String>(ending: ":seek")
        HTTP.Query.form(GooglePubsubContracts.API.Projects.Subscriptions.Request.SeekQuery.self)
        HTTP.Body.json(GooglePubsubContracts.API.Projects.Subscriptions.Request.Seek.self)
    }
}

extension GooglePubsubContracts.API.Projects.Subscriptions.SetIamPolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "subscriptions"
        HTTP.Segment.Value<String>(ending: ":setIamPolicy")
        HTTP.Query.form(GooglePubsubContracts.API.Projects.Subscriptions.Request.SetIamPolicyQuery.self)
        HTTP.Body.json(GooglePubsubContracts.API.Projects.Subscriptions.Request.SetIamPolicy.self)
    }
}

extension GooglePubsubContracts.API.Projects.Subscriptions.TestIamPermissions: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "subscriptions"
        HTTP.Segment.Value<String>(ending: ":testIamPermissions")
        HTTP.Query.form(GooglePubsubContracts.API.Projects.Subscriptions.Request.TestIamPermissionsQuery.self)
        HTTP.Body.json(GooglePubsubContracts.API.Projects.Subscriptions.Request.TestIamPermissions.self)
    }
}

extension GooglePubsubContracts.API.Projects.Subscriptions {
    public enum Request {}
}

extension GooglePubsubContracts.API.Projects.Subscriptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Acknowledge: Hashable, Sendable, JSON.Coded {
        @Named("ackIds")
        public var ackIds: [String]

        public init(ackIds: [String]) {
            self.ackIds = ackIds
        }
    }
}

extension GooglePubsubContracts.API.Projects.Subscriptions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GooglePubsubContracts.API.Projects.Subscriptions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GooglePubsubContracts.API.Projects.Subscriptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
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
        public var state: GooglePubsubContracts.API.Projects.Subscriptions.Request.Create.State?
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
            state: GooglePubsubContracts.API.Projects.Subscriptions.Request.Create.State? = nil,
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

extension GooglePubsubContracts.API.Projects.Subscriptions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GooglePubsubContracts.API.Projects.Subscriptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var subscription: Google.Pubsub.Subscription
        @Named("updateMask")
        public var updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>

        @inline(never)
        public init(subscription: Google.Pubsub.Subscription, updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>) {
            self.subscription = subscription
            self.updateMask = updateMask
        }
    }
}

extension GooglePubsubContracts.API.Projects.Subscriptions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DetachQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GooglePubsubContracts.API.Projects.Subscriptions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIamPolicyQuery: Hashable, Sendable, Form.Coded {
        @Named("options.requestedPolicyVersion")
        public var optionsRequestedPolicyVersion: Int32?
        public var fields: String?

        public init(optionsRequestedPolicyVersion: Int32? = nil, fields: String? = nil) {
            self.optionsRequestedPolicyVersion = optionsRequestedPolicyVersion
            self.fields = fields
        }
    }
}

extension GooglePubsubContracts.API.Projects.Subscriptions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        public var fields: String?

        public init(pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) {
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.fields = fields
        }
    }
}

extension GooglePubsubContracts.API.Projects.Subscriptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModifyAckDeadline: Hashable, Sendable, JSON.Coded {
        @Named("ackDeadlineSeconds")
        public var ackDeadlineSeconds: Int32
        @Named("ackIds")
        public var ackIds: [String]

        public init(ackDeadlineSeconds: Int32, ackIds: [String]) {
            self.ackDeadlineSeconds = ackDeadlineSeconds
            self.ackIds = ackIds
        }
    }
}

extension GooglePubsubContracts.API.Projects.Subscriptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModifyPushConfig: Hashable, Sendable, JSON.Coded {
        @Named("pushConfig")
        public var pushConfig: Google.Pubsub.PushConfig

        public init(pushConfig: Google.Pubsub.PushConfig) {
            self.pushConfig = pushConfig
        }
    }
}

extension GooglePubsubContracts.API.Projects.Subscriptions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PullQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GooglePubsubContracts.API.Projects.Subscriptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pull: Hashable, Sendable, JSON.Coded {
        @Named("maxMessages")
        public var maxMessages: Int32
        @Named("returnImmediately")
        public var returnImmediately: Bool?

        public init(maxMessages: Int32, returnImmediately: Bool? = nil) {
            self.maxMessages = maxMessages
            self.returnImmediately = returnImmediately
        }
    }
}

extension GooglePubsubContracts.API.Projects.Subscriptions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SeekQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GooglePubsubContracts.API.Projects.Subscriptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Seek: Hashable, Sendable, JSON.Coded {
        public var snapshot: String?
        public var time: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(snapshot: String? = nil, time: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.snapshot = snapshot
            self.time = time
        }
    }
}

extension GooglePubsubContracts.API.Projects.Subscriptions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SetIamPolicyQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GooglePubsubContracts.API.Projects.Subscriptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetIamPolicy: Hashable, Sendable, JSON.Coded {
        public var policy: Google.Pubsub.Policy

        public init(policy: Google.Pubsub.Policy) {
            self.policy = policy
        }
    }
}

extension GooglePubsubContracts.API.Projects.Subscriptions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct TestIamPermissionsQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GooglePubsubContracts.API.Projects.Subscriptions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TestIamPermissions: Hashable, Sendable, JSON.Coded {
        public var permissions: [String]?

        public init(permissions: [String]? = nil) {
            self.permissions = permissions
        }
    }
}

extension GooglePubsubContracts.API.Projects.Subscriptions.Request.Create.State {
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

extension GooglePubsubContracts.API.Projects.Subscriptions.Request.Create {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case active
        case resourceError
        case other(String)
    }
}

public import Coder
import Coder_Macros
public import Form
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
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GooglePubsubContracts.API.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Topics: Topics.Interface, Sendable {
        public protocol Interface {
            var snapshots: GooglePubsubContracts.API.Projects.Topics.Snapshots { get }
            var subscriptions: GooglePubsubContracts.API.Projects.Topics.Subscriptions { get }
            func getIamPolicy(
                projectId: String,
                topicId: String,
                _ query: GooglePubsubContracts.API.Projects.Topics.Request.GetIamPolicyQuery
            ) async throws(Google.Pubsub.Failure) -> Google.Pubsub.Policy
            func publish(
                projectId: String,
                topicId: String,
                _ query: GooglePubsubContracts.API.Projects.Topics.Request.PublishQuery,
                _ request: GooglePubsubContracts.API.Projects.Topics.Request.Publish
            ) async throws(Google.Pubsub.Failure) -> Google.Pubsub.PublishResponse
            func setIamPolicy(
                projectId: String,
                topicId: String,
                _ query: GooglePubsubContracts.API.Projects.Topics.Request.SetIamPolicyQuery,
                _ request: GooglePubsubContracts.API.Projects.Topics.Request.SetIamPolicy
            ) async throws(Google.Pubsub.Failure) -> Google.Pubsub.Policy
            func testIamPermissions(
                projectId: String,
                topicId: String,
                _ query: GooglePubsubContracts.API.Projects.Topics.Request.TestIamPermissionsQuery,
                _ request: GooglePubsubContracts.API.Projects.Topics.Request.TestIamPermissions
            ) async throws(Google.Pubsub.Failure) -> Google.Pubsub.TestIamPermissionsResponse
            func get(projectId: String, topicId: String, _ query: GooglePubsubContracts.API.Projects.Topics.Request.GetQuery) async throws(Google.Pubsub.Failure) -> Google.Pubsub.Topic
            func create(
                projectId: String,
                topicId: String,
                _ query: GooglePubsubContracts.API.Projects.Topics.Request.CreateQuery,
                _ request: GooglePubsubContracts.API.Projects.Topics.Request.Create
            ) async throws(Google.Pubsub.Failure) -> Google.Pubsub.Topic
            func update(
                projectId: String,
                topicId: String,
                _ query: GooglePubsubContracts.API.Projects.Topics.Request.UpdateQuery,
                _ request: GooglePubsubContracts.API.Projects.Topics.Request.Update
            ) async throws(Google.Pubsub.Failure) -> Google.Pubsub.Topic
            func delete(projectId: String, topicId: String) async throws(Google.Pubsub.Failure)
            func list(projectId: String, _ query: GooglePubsubContracts.API.Projects.Topics.Request.ListQuery) async throws(Google.Pubsub.Failure) -> Google.Pubsub.ListTopicsResponse
        }
    }
}

extension GooglePubsubContracts.API.Projects.Topics: HTTP.Interface {}

extension GooglePubsubContracts.API.Projects.Topics.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "topics"
        \.topicId
        HTTP.Query.form(GooglePubsubContracts.API.Projects.Topics.Request.GetQuery.self)
    }
}

extension GooglePubsubContracts.API.Projects.Topics.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/projects"
        \.projectId
        "topics"
        \.topicId
        HTTP.Query.form(GooglePubsubContracts.API.Projects.Topics.Request.CreateQuery.self)
        HTTP.Body.json(GooglePubsubContracts.API.Projects.Topics.Request.Create.self)
    }
}

extension GooglePubsubContracts.API.Projects.Topics.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.projectId
        "topics"
        \.topicId
        HTTP.Query.form(GooglePubsubContracts.API.Projects.Topics.Request.UpdateQuery.self)
        HTTP.Body.json(GooglePubsubContracts.API.Projects.Topics.Request.Update.self)
    }
}

extension GooglePubsubContracts.API.Projects.Topics.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "topics"
        \.topicId
    }
}

extension GooglePubsubContracts.API.Projects.Topics.GetIamPolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "topics"
        HTTP.Segment.Value<String>(ending: ":getIamPolicy")
        HTTP.Query.form(GooglePubsubContracts.API.Projects.Topics.Request.GetIamPolicyQuery.self)
    }
}

extension GooglePubsubContracts.API.Projects.Topics.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "topics"
        HTTP.Query.form(GooglePubsubContracts.API.Projects.Topics.Request.ListQuery.self)
    }
}

extension GooglePubsubContracts.API.Projects.Topics.Publish: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "topics"
        HTTP.Segment.Value<String>(ending: ":publish")
        HTTP.Query.form(GooglePubsubContracts.API.Projects.Topics.Request.PublishQuery.self)
        HTTP.Body.json(GooglePubsubContracts.API.Projects.Topics.Request.Publish.self)
    }
}

extension GooglePubsubContracts.API.Projects.Topics.SetIamPolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "topics"
        HTTP.Segment.Value<String>(ending: ":setIamPolicy")
        HTTP.Query.form(GooglePubsubContracts.API.Projects.Topics.Request.SetIamPolicyQuery.self)
        HTTP.Body.json(GooglePubsubContracts.API.Projects.Topics.Request.SetIamPolicy.self)
    }
}

extension GooglePubsubContracts.API.Projects.Topics.TestIamPermissions: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "topics"
        HTTP.Segment.Value<String>(ending: ":testIamPermissions")
        HTTP.Query.form(GooglePubsubContracts.API.Projects.Topics.Request.TestIamPermissionsQuery.self)
        HTTP.Body.json(GooglePubsubContracts.API.Projects.Topics.Request.TestIamPermissions.self)
    }
}

extension GooglePubsubContracts.API.Projects.Topics {
    public enum Request {}
}

extension GooglePubsubContracts.API.Projects.Topics.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GooglePubsubContracts.API.Projects.Topics.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GooglePubsubContracts.API.Projects.Topics.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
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
        public var state: GooglePubsubContracts.API.Projects.Topics.Request.Create.State?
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
            state: GooglePubsubContracts.API.Projects.Topics.Request.Create.State? = nil,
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

extension GooglePubsubContracts.API.Projects.Topics.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GooglePubsubContracts.API.Projects.Topics.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var topic: Google.Pubsub.Topic
        @Named("updateMask")
        public var updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>

        @inline(never)
        public init(topic: Google.Pubsub.Topic, updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>) {
            self.topic = topic
            self.updateMask = updateMask
        }
    }
}

extension GooglePubsubContracts.API.Projects.Topics.Request {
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

extension GooglePubsubContracts.API.Projects.Topics.Request {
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

extension GooglePubsubContracts.API.Projects.Topics.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct PublishQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GooglePubsubContracts.API.Projects.Topics.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Publish: Hashable, Sendable, JSON.Coded {
        public var messages: [Google.Pubsub.PubsubMessage]

        public init(messages: [Google.Pubsub.PubsubMessage]) {
            self.messages = messages
        }
    }
}

extension GooglePubsubContracts.API.Projects.Topics.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SetIamPolicyQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GooglePubsubContracts.API.Projects.Topics.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetIamPolicy: Hashable, Sendable, JSON.Coded {
        public var policy: Google.Pubsub.Policy

        public init(policy: Google.Pubsub.Policy) {
            self.policy = policy
        }
    }
}

extension GooglePubsubContracts.API.Projects.Topics.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct TestIamPermissionsQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GooglePubsubContracts.API.Projects.Topics.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TestIamPermissions: Hashable, Sendable, JSON.Coded {
        public var permissions: [String]?

        public init(permissions: [String]? = nil) {
            self.permissions = permissions
        }
    }
}

extension GooglePubsubContracts.API.Projects.Topics.Request.Create.State {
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

extension GooglePubsubContracts.API.Projects.Topics.Request.Create {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stateUnspecified
        case active
        case ingestionResourceError
        case other(String)
    }
}

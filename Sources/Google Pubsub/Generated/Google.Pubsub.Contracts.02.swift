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
    public struct Snapshots: Snapshots.Interface, Sendable {
        public protocol Interface {
            func getIamPolicy(
                projectId: String,
                snapshotId: String,
                _ query: GooglePubsubContracts.API.Projects.Snapshots.Request.GetIamPolicyQuery
            ) async throws(Google.Pubsub.Failure) -> Google.Pubsub.Policy
            func setIamPolicy(
                projectId: String,
                snapshotId: String,
                _ query: GooglePubsubContracts.API.Projects.Snapshots.Request.SetIamPolicyQuery,
                _ request: GooglePubsubContracts.API.Projects.Snapshots.Request.SetIamPolicy
            ) async throws(Google.Pubsub.Failure) -> Google.Pubsub.Policy
            func testIamPermissions(
                projectId: String,
                snapshotId: String,
                _ query: GooglePubsubContracts.API.Projects.Snapshots.Request.TestIamPermissionsQuery,
                _ request: GooglePubsubContracts.API.Projects.Snapshots.Request.TestIamPermissions
            ) async throws(Google.Pubsub.Failure) -> Google.Pubsub.TestIamPermissionsResponse
            func get(projectId: String, snapshotId: String, _ query: GooglePubsubContracts.API.Projects.Snapshots.Request.GetQuery) async throws(Google.Pubsub.Failure) -> Google.Pubsub.Snapshot
            func create(
                projectId: String,
                snapshotId: String,
                _ query: GooglePubsubContracts.API.Projects.Snapshots.Request.CreateQuery,
                _ request: GooglePubsubContracts.API.Projects.Snapshots.Request.Create
            ) async throws(Google.Pubsub.Failure) -> Google.Pubsub.Snapshot
            func update(
                projectId: String,
                snapshotId: String,
                _ query: GooglePubsubContracts.API.Projects.Snapshots.Request.UpdateQuery,
                _ request: GooglePubsubContracts.API.Projects.Snapshots.Request.Update
            ) async throws(Google.Pubsub.Failure) -> Google.Pubsub.Snapshot
            func delete(projectId: String, snapshotId: String) async throws(Google.Pubsub.Failure)
            func list(projectId: String, _ query: GooglePubsubContracts.API.Projects.Snapshots.Request.ListQuery) async throws(Google.Pubsub.Failure) -> Google.Pubsub.ListSnapshotsResponse
        }
    }
}

extension GooglePubsubContracts.API.Projects.Snapshots: HTTP.Interface {}

extension GooglePubsubContracts.API.Projects.Snapshots.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "snapshots"
        \.snapshotId
        HTTP.Query.form(GooglePubsubContracts.API.Projects.Snapshots.Request.GetQuery.self)
    }
}

extension GooglePubsubContracts.API.Projects.Snapshots.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v1/projects"
        \.projectId
        "snapshots"
        \.snapshotId
        HTTP.Query.form(GooglePubsubContracts.API.Projects.Snapshots.Request.CreateQuery.self)
        HTTP.Body.json(GooglePubsubContracts.API.Projects.Snapshots.Request.Create.self)
    }
}

extension GooglePubsubContracts.API.Projects.Snapshots.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v1/projects"
        \.projectId
        "snapshots"
        \.snapshotId
        HTTP.Query.form(GooglePubsubContracts.API.Projects.Snapshots.Request.UpdateQuery.self)
        HTTP.Body.json(GooglePubsubContracts.API.Projects.Snapshots.Request.Update.self)
    }
}

extension GooglePubsubContracts.API.Projects.Snapshots.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "snapshots"
        \.snapshotId
    }
}

extension GooglePubsubContracts.API.Projects.Snapshots.GetIamPolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "snapshots"
        HTTP.Segment.Value<String>(ending: ":getIamPolicy")
        HTTP.Query.form(GooglePubsubContracts.API.Projects.Snapshots.Request.GetIamPolicyQuery.self)
    }
}

extension GooglePubsubContracts.API.Projects.Snapshots.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "snapshots"
        HTTP.Query.form(GooglePubsubContracts.API.Projects.Snapshots.Request.ListQuery.self)
    }
}

extension GooglePubsubContracts.API.Projects.Snapshots.SetIamPolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "snapshots"
        HTTP.Segment.Value<String>(ending: ":setIamPolicy")
        HTTP.Query.form(GooglePubsubContracts.API.Projects.Snapshots.Request.SetIamPolicyQuery.self)
        HTTP.Body.json(GooglePubsubContracts.API.Projects.Snapshots.Request.SetIamPolicy.self)
    }
}

extension GooglePubsubContracts.API.Projects.Snapshots.TestIamPermissions: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "snapshots"
        HTTP.Segment.Value<String>(ending: ":testIamPermissions")
        HTTP.Query.form(GooglePubsubContracts.API.Projects.Snapshots.Request.TestIamPermissionsQuery.self)
        HTTP.Body.json(GooglePubsubContracts.API.Projects.Snapshots.Request.TestIamPermissions.self)
    }
}

extension GooglePubsubContracts.API.Projects.Snapshots {
    public enum Request {}
}

extension GooglePubsubContracts.API.Projects.Snapshots.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GooglePubsubContracts.API.Projects.Snapshots.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GooglePubsubContracts.API.Projects.Snapshots.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var subscription: String
        public var labels: [String: String]?
        public var tags: [String: String]?

        public init(subscription: String, labels: [String: String]? = nil, tags: [String: String]? = nil) {
            self.subscription = subscription
            self.labels = labels
            self.tags = tags
        }
    }
}

extension GooglePubsubContracts.API.Projects.Snapshots.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GooglePubsubContracts.API.Projects.Snapshots.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var snapshot: Google.Pubsub.Snapshot
        @Named("updateMask")
        public var updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>

        public init(snapshot: Google.Pubsub.Snapshot, updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>) {
            self.snapshot = snapshot
            self.updateMask = updateMask
        }
    }
}

extension GooglePubsubContracts.API.Projects.Snapshots.Request {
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

extension GooglePubsubContracts.API.Projects.Snapshots.Request {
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

extension GooglePubsubContracts.API.Projects.Snapshots.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SetIamPolicyQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GooglePubsubContracts.API.Projects.Snapshots.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetIamPolicy: Hashable, Sendable, JSON.Coded {
        public var policy: Google.Pubsub.Policy

        public init(policy: Google.Pubsub.Policy) {
            self.policy = policy
        }
    }
}

extension GooglePubsubContracts.API.Projects.Snapshots.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct TestIamPermissionsQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GooglePubsubContracts.API.Projects.Snapshots.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TestIamPermissions: Hashable, Sendable, JSON.Coded {
        public var permissions: [String]?

        public init(permissions: [String]? = nil) {
            self.permissions = permissions
        }
    }
}

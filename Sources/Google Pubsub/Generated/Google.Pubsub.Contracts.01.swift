public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4648
public import Form_Macros
public import Google_Pubsub_Types
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
public import IETF_RFC_4648
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_4648
public import JSON_Macros

extension GooglePubsubContracts.API.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Schemas: Schemas.Interface, Sendable {
        public protocol Interface {
            func commit(
                projectId: String,
                schemaId: String,
                _ query: GooglePubsubContracts.API.Projects.Schemas.Request.CommitQuery,
                _ request: GooglePubsubContracts.API.Projects.Schemas.Request.Commit
            ) async throws(Google.Pubsub.Failure) -> Google.Pubsub.Schema
            func deleteRevision(
                projectId: String,
                schemaId: String,
                _ query: GooglePubsubContracts.API.Projects.Schemas.Request.DeleteRevisionQuery
            ) async throws(Google.Pubsub.Failure) -> Google.Pubsub.Schema
            func getIamPolicy(
                projectId: String,
                schemaId: String,
                _ query: GooglePubsubContracts.API.Projects.Schemas.Request.GetIamPolicyQuery
            ) async throws(Google.Pubsub.Failure) -> Google.Pubsub.Policy
            func listRevisions(
                projectId: String,
                schemaId: String,
                _ query: GooglePubsubContracts.API.Projects.Schemas.Request.ListRevisionsQuery
            ) async throws(Google.Pubsub.Failure) -> Google.Pubsub.ListSchemaRevisionsResponse
            func rollback(
                projectId: String,
                schemaId: String,
                _ query: GooglePubsubContracts.API.Projects.Schemas.Request.RollbackQuery,
                _ request: GooglePubsubContracts.API.Projects.Schemas.Request.Rollback
            ) async throws(Google.Pubsub.Failure) -> Google.Pubsub.Schema
            func setIamPolicy(
                projectId: String,
                schemaId: String,
                _ query: GooglePubsubContracts.API.Projects.Schemas.Request.SetIamPolicyQuery,
                _ request: GooglePubsubContracts.API.Projects.Schemas.Request.SetIamPolicy
            ) async throws(Google.Pubsub.Failure) -> Google.Pubsub.Policy
            func testIamPermissions(
                projectId: String,
                schemaId: String,
                _ query: GooglePubsubContracts.API.Projects.Schemas.Request.TestIamPermissionsQuery,
                _ request: GooglePubsubContracts.API.Projects.Schemas.Request.TestIamPermissions
            ) async throws(Google.Pubsub.Failure) -> Google.Pubsub.TestIamPermissionsResponse
            func list(projectId: String, _ query: GooglePubsubContracts.API.Projects.Schemas.Request.ListQuery) async throws(Google.Pubsub.Failure) -> Google.Pubsub.ListSchemasResponse
            func create(
                projectId: String,
                _ query: GooglePubsubContracts.API.Projects.Schemas.Request.CreateQuery,
                _ request: GooglePubsubContracts.API.Projects.Schemas.Request.Create
            ) async throws(Google.Pubsub.Failure) -> Google.Pubsub.Schema
            func get(projectId: String, schemaId: String, _ query: GooglePubsubContracts.API.Projects.Schemas.Request.GetQuery) async throws(Google.Pubsub.Failure) -> Google.Pubsub.Schema
            func delete(projectId: String, schemaId: String) async throws(Google.Pubsub.Failure)
            func validate(
                projectId: String,
                _ query: GooglePubsubContracts.API.Projects.Schemas.Request.ValidateQuery,
                _ request: GooglePubsubContracts.API.Projects.Schemas.Request.Validate
            ) async throws(Google.Pubsub.Failure) -> JSON
            func validateMessage(
                projectId: String,
                _ query: GooglePubsubContracts.API.Projects.Schemas.Request.ValidateMessageQuery,
                _ request: GooglePubsubContracts.API.Projects.Schemas.Request.ValidateMessage
            ) async throws(Google.Pubsub.Failure) -> JSON
        }
    }
}

extension GooglePubsubContracts.API.Projects.Schemas: HTTP.Interface {}

extension GooglePubsubContracts.API.Projects.Schemas.Commit: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "schemas"
        HTTP.Segment.Value<String>(ending: ":commit")
        HTTP.Query.form(GooglePubsubContracts.API.Projects.Schemas.Request.CommitQuery.self)
        HTTP.Body.json(GooglePubsubContracts.API.Projects.Schemas.Request.Commit.self)
    }
}

extension GooglePubsubContracts.API.Projects.Schemas.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "schemas"
        HTTP.Query.form(GooglePubsubContracts.API.Projects.Schemas.Request.ListQuery.self)
    }
}

extension GooglePubsubContracts.API.Projects.Schemas.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "schemas"
        HTTP.Query.form(GooglePubsubContracts.API.Projects.Schemas.Request.CreateQuery.self)
        HTTP.Body.json(GooglePubsubContracts.API.Projects.Schemas.Request.Create.self)
    }
}

extension GooglePubsubContracts.API.Projects.Schemas.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "schemas"
        \.schemaId
        HTTP.Query.form(GooglePubsubContracts.API.Projects.Schemas.Request.GetQuery.self)
    }
}

extension GooglePubsubContracts.API.Projects.Schemas.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "schemas"
        \.schemaId
    }
}

extension GooglePubsubContracts.API.Projects.Schemas.DeleteRevision: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v1/projects"
        \.projectId
        "schemas"
        HTTP.Segment.Value<String>(ending: ":deleteRevision")
        HTTP.Query.form(GooglePubsubContracts.API.Projects.Schemas.Request.DeleteRevisionQuery.self)
    }
}

extension GooglePubsubContracts.API.Projects.Schemas.GetIamPolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "schemas"
        HTTP.Segment.Value<String>(ending: ":getIamPolicy")
        HTTP.Query.form(GooglePubsubContracts.API.Projects.Schemas.Request.GetIamPolicyQuery.self)
    }
}

extension GooglePubsubContracts.API.Projects.Schemas.ListRevisions: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "schemas"
        HTTP.Segment.Value<String>(ending: ":listRevisions")
        HTTP.Query.form(GooglePubsubContracts.API.Projects.Schemas.Request.ListRevisionsQuery.self)
    }
}

extension GooglePubsubContracts.API.Projects.Schemas.Rollback: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "schemas"
        HTTP.Segment.Value<String>(ending: ":rollback")
        HTTP.Query.form(GooglePubsubContracts.API.Projects.Schemas.Request.RollbackQuery.self)
        HTTP.Body.json(GooglePubsubContracts.API.Projects.Schemas.Request.Rollback.self)
    }
}

extension GooglePubsubContracts.API.Projects.Schemas.SetIamPolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "schemas"
        HTTP.Segment.Value<String>(ending: ":setIamPolicy")
        HTTP.Query.form(GooglePubsubContracts.API.Projects.Schemas.Request.SetIamPolicyQuery.self)
        HTTP.Body.json(GooglePubsubContracts.API.Projects.Schemas.Request.SetIamPolicy.self)
    }
}

extension GooglePubsubContracts.API.Projects.Schemas.TestIamPermissions: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "schemas"
        HTTP.Segment.Value<String>(ending: ":testIamPermissions")
        HTTP.Query.form(GooglePubsubContracts.API.Projects.Schemas.Request.TestIamPermissionsQuery.self)
        HTTP.Body.json(GooglePubsubContracts.API.Projects.Schemas.Request.TestIamPermissions.self)
    }
}

extension GooglePubsubContracts.API.Projects.Schemas.Validate: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "schemas:validate"
        HTTP.Query.form(GooglePubsubContracts.API.Projects.Schemas.Request.ValidateQuery.self)
        HTTP.Body.json(GooglePubsubContracts.API.Projects.Schemas.Request.Validate.self)
    }
}

extension GooglePubsubContracts.API.Projects.Schemas.ValidateMessage: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v1/projects"
        \.projectId
        "schemas:validateMessage"
        HTTP.Query.form(GooglePubsubContracts.API.Projects.Schemas.Request.ValidateMessageQuery.self)
        HTTP.Body.json(GooglePubsubContracts.API.Projects.Schemas.Request.ValidateMessage.self)
    }
}

extension GooglePubsubContracts.API.Projects.Schemas {
    public enum Request {}
}

extension GooglePubsubContracts.API.Projects.Schemas.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CommitQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GooglePubsubContracts.API.Projects.Schemas.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Commit: Hashable, Sendable, JSON.Coded {
        public var schema: Google.Pubsub.Schema

        public init(schema: Google.Pubsub.Schema) {
            self.schema = schema
        }
    }
}

extension GooglePubsubContracts.API.Projects.Schemas.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        public var view: GooglePubsubContracts.API.Projects.Schemas.Request.ListQuery.View?
        public var fields: String?

        public init(pageSize: Int32? = nil, pageToken: String? = nil, view: GooglePubsubContracts.API.Projects.Schemas.Request.ListQuery.View? = nil, fields: String? = nil) {
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.view = view
            self.fields = fields
        }
    }
}

extension GooglePubsubContracts.API.Projects.Schemas.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("schemaId")
        public var schemaId: String?
        public var fields: String?

        public init(schemaId: String? = nil, fields: String? = nil) {
            self.schemaId = schemaId
            self.fields = fields
        }
    }
}

extension GooglePubsubContracts.API.Projects.Schemas.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("compiledProtoSchema")
        public var compiledProtoSchema: Google.Pubsub.CompiledProtoSchema?
        public var definition: String?
        public var name: String?
        @Named("revisionCreateTime")
        public var revisionCreateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("revisionId")
        public var revisionId: String?
        public var type: GooglePubsubContracts.API.Projects.Schemas.Request.Create.TypeValue?

        public init(
            compiledProtoSchema: Google.Pubsub.CompiledProtoSchema? = nil,
            definition: String? = nil,
            name: String? = nil,
            revisionCreateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            revisionId: String? = nil,
            type: GooglePubsubContracts.API.Projects.Schemas.Request.Create.TypeValue? = nil
        ) {
            self.compiledProtoSchema = compiledProtoSchema
            self.definition = definition
            self.name = name
            self.revisionCreateTime = revisionCreateTime
            self.revisionId = revisionId
            self.type = type
        }
    }
}

extension GooglePubsubContracts.API.Projects.Schemas.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var view: GooglePubsubContracts.API.Projects.Schemas.Request.GetQuery.View?
        public var fields: String?

        public init(view: GooglePubsubContracts.API.Projects.Schemas.Request.GetQuery.View? = nil, fields: String? = nil) {
            self.view = view
            self.fields = fields
        }
    }
}

extension GooglePubsubContracts.API.Projects.Schemas.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteRevisionQuery: Hashable, Sendable, Form.Coded {
        @Named("revisionId")
        public var revisionId: String?
        public var fields: String?

        public init(revisionId: String? = nil, fields: String? = nil) {
            self.revisionId = revisionId
            self.fields = fields
        }
    }
}

extension GooglePubsubContracts.API.Projects.Schemas.Request {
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

extension GooglePubsubContracts.API.Projects.Schemas.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListRevisionsQuery: Hashable, Sendable, Form.Coded {
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        public var view: GooglePubsubContracts.API.Projects.Schemas.Request.ListRevisionsQuery.View?
        public var fields: String?

        public init(pageSize: Int32? = nil, pageToken: String? = nil, view: GooglePubsubContracts.API.Projects.Schemas.Request.ListRevisionsQuery.View? = nil, fields: String? = nil) {
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.view = view
            self.fields = fields
        }
    }
}

extension GooglePubsubContracts.API.Projects.Schemas.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct RollbackQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GooglePubsubContracts.API.Projects.Schemas.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Rollback: Hashable, Sendable, JSON.Coded {
        @Named("revisionId")
        public var revisionId: String

        public init(revisionId: String) {
            self.revisionId = revisionId
        }
    }
}

extension GooglePubsubContracts.API.Projects.Schemas.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SetIamPolicyQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GooglePubsubContracts.API.Projects.Schemas.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetIamPolicy: Hashable, Sendable, JSON.Coded {
        public var policy: Google.Pubsub.Policy

        public init(policy: Google.Pubsub.Policy) {
            self.policy = policy
        }
    }
}

extension GooglePubsubContracts.API.Projects.Schemas.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct TestIamPermissionsQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GooglePubsubContracts.API.Projects.Schemas.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TestIamPermissions: Hashable, Sendable, JSON.Coded {
        public var permissions: [String]?

        public init(permissions: [String]? = nil) {
            self.permissions = permissions
        }
    }
}

extension GooglePubsubContracts.API.Projects.Schemas.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ValidateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GooglePubsubContracts.API.Projects.Schemas.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Validate: Hashable, Sendable, JSON.Coded {
        public var schema: Google.Pubsub.Schema

        public init(schema: Google.Pubsub.Schema) {
            self.schema = schema
        }
    }
}

extension GooglePubsubContracts.API.Projects.Schemas.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ValidateMessageQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GooglePubsubContracts.API.Projects.Schemas.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ValidateMessage: Hashable, Sendable, JSON.Coded {
        public var encoding: GooglePubsubContracts.API.Projects.Schemas.Request.ValidateMessage.Encoding?
        public var message: IETF.RFC.`4648`.Base64.Bytes?
        public var name: String?
        public var schema: Google.Pubsub.Schema?

        public init(
            encoding: GooglePubsubContracts.API.Projects.Schemas.Request.ValidateMessage.Encoding? = nil,
            message: IETF.RFC.`4648`.Base64.Bytes? = nil,
            name: String? = nil,
            schema: Google.Pubsub.Schema? = nil
        ) {
            self.encoding = encoding
            self.message = message
            self.name = name
            self.schema = schema
        }
    }
}

extension GooglePubsubContracts.API.Projects.Schemas.Request.ListQuery.View {
    public var description: String { rawValue }
}

extension GooglePubsubContracts.API.Projects.Schemas.Request.ListQuery {
    public enum View: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case schemaViewUnspecified = "SCHEMA_VIEW_UNSPECIFIED"
        case basic = "BASIC"
        case full = "FULL"
    }
}

extension GooglePubsubContracts.API.Projects.Schemas.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TYPE_UNSPECIFIED": .typeUnspecified
            case "PROTOCOL_BUFFER": .protocolBuffer
            case "AVRO": .avro
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .typeUnspecified: "TYPE_UNSPECIFIED"
        case .protocolBuffer: "PROTOCOL_BUFFER"
        case .avro: "AVRO"
        case .other(let value): value
        }
    }
}

extension GooglePubsubContracts.API.Projects.Schemas.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case typeUnspecified
        case protocolBuffer
        case avro
        case other(String)
    }
}

extension GooglePubsubContracts.API.Projects.Schemas.Request.GetQuery.View {
    public var description: String { rawValue }
}

extension GooglePubsubContracts.API.Projects.Schemas.Request.GetQuery {
    public enum View: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case schemaViewUnspecified = "SCHEMA_VIEW_UNSPECIFIED"
        case basic = "BASIC"
        case full = "FULL"
    }
}

extension GooglePubsubContracts.API.Projects.Schemas.Request.ListRevisionsQuery.View {
    public var description: String { rawValue }
}

extension GooglePubsubContracts.API.Projects.Schemas.Request.ListRevisionsQuery {
    public enum View: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case schemaViewUnspecified = "SCHEMA_VIEW_UNSPECIFIED"
        case basic = "BASIC"
        case full = "FULL"
    }
}

extension GooglePubsubContracts.API.Projects.Schemas.Request.ValidateMessage.Encoding {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ENCODING_UNSPECIFIED": .encodingUnspecified
            case "JSON": .json
            case "BINARY": .binary
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .encodingUnspecified: "ENCODING_UNSPECIFIED"
        case .json: "JSON"
        case .binary: "BINARY"
        case .other(let value): value
        }
    }
}

extension GooglePubsubContracts.API.Projects.Schemas.Request.ValidateMessage {
    public enum Encoding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case encodingUnspecified
        case json
        case binary
        case other(String)
    }
}

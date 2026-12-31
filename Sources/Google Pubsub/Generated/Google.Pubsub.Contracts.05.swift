import Coder_Macros
public import Form
public import Form_Macros
public import Google_Pubsub_Types
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension GooglePubsubContracts.API.Projects.Topics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Subscriptions: Subscriptions.Interface, Sendable {
        public protocol Interface {
            func list(
                projectId: String,
                topicId: String,
                _ query: GooglePubsubContracts.API.Projects.Topics.Subscriptions.Request.ListQuery
            ) async throws(Google.Pubsub.Failure) -> Google.Pubsub.ListTopicSubscriptionsResponse
        }
    }
}

extension GooglePubsubContracts.API.Projects.Topics.Subscriptions: HTTP.Interface {}

extension GooglePubsubContracts.API.Projects.Topics.Subscriptions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v1/projects"
        \.projectId
        "topics"
        \.topicId
        "subscriptions"
        HTTP.Query.form(GooglePubsubContracts.API.Projects.Topics.Subscriptions.Request.ListQuery.self)
    }
}

extension GooglePubsubContracts.API.Projects.Topics.Subscriptions {
    public enum Request {}
}

extension GooglePubsubContracts.API.Projects.Topics.Subscriptions.Request {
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
